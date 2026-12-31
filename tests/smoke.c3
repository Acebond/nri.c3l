module smoke;

import nri;
import std::io;

struct Diagnostics
{
    uint errors;
    uint aborts;
}

fn void on_message(nri::Message kind, ZString file, uint line, ZString text, void* user_arg)
{
    Diagnostics* state = (Diagnostics*)user_arg;
    if (kind == nri::MESSAGE_ERROR && file != null && line != 0 && text != null)
    {
        state.errors++;
    }
}

fn void on_abort(void* user_arg)
{
    Diagnostics* state = (Diagnostics*)user_arg;
    state.aborts++;
}

fn bool succeeded(nri::Result result, String operation)
{
    if (result == nri::SUCCESS) return true;
    io::printfn("%s failed with NRI result %d", operation, (int)result);
    return false;
}

fn bool exercise(nri::AdapterDesc* adapter)
{
    Diagnostics state;
    nri::DeviceCreationDesc desc = {
        .graphics_api = nri::GRAPHICS_API_NONE,
        .adapter_desc = adapter,
        .callback_interface = {
            .message_callback = &on_message,
            .abort_execution = &on_abort,
            .user_arg = &state
        }
    };
    nri::Device* device;
    if (!succeeded(nri::create_device(&desc, &device), "create device") || device == null)
    {
        return false;
    }
    defer nri::destroy_device(device);

    nri::CoreInterface api;
    if (!succeeded(nri::get_core_interface(device, &api), "get CoreInterface")) return false;

    nri::DeviceDesc* info = api.get_device_desc(device);
    if (info == null || info.graphics_api != nri::GRAPHICS_API_NONE ||
        info.nri_version != nri::VERSION || !info.viewport.max_num)
    {
        return false;
    }

    nri::Queue* queue;
    if (!succeeded(api.get_queue(device, nri::QUEUE_TYPE_GRAPHICS, 0, &queue), "get queue") || queue == null)
    {
        return false;
    }

    nri::BufferDesc buffer_desc = {
        .size = 4096,
        .usage = nri::BUFFER_USAGE_BITS_VERTEX | nri::BUFFER_USAGE_BITS_INDEX
    };
    nri::Buffer* buffer;
    if (!succeeded(api.create_committed_buffer(device, nri::MEMORY_LOCATION_DEVICE, 0.0f, &buffer_desc, &buffer), "create buffer") || buffer == null)
    {
        return false;
    }
    defer api.destroy_buffer(buffer);

    if (api.get_buffer_desc(buffer) == null) return false;
    if (!succeeded(api.queue_wait_idle(queue), "queue wait idle")) return false;
    if (!succeeded(api.device_wait_idle(device), "device wait idle")) return false;
    if (state.errors || state.aborts) return false;

    // Exercise both native-to-C3 callbacks without relying on the validation layer.
    usz scratch;
    nri::Result result = nri::get_interface(device, "UnknownInterface", usz::size, &scratch);
    return result == nri::INVALID_ARGUMENT && state.errors == 1 && state.aborts == 1;
}

fn int main()
{
    uint count;
    if (!succeeded(nri::enumerate_adapters(null, &count, nri::GRAPHICS_API_NONE), "count adapters") || !count)
    {
        return 1;
    }

    nri::AdapterDesc adapter;
    count = 1;
    if (!succeeded(nri::enumerate_adapters(&adapter, &count, nri::GRAPHICS_API_NONE), "read adapter") || count != 1)
    {
        return 1;
    }

    if (!exercise(null) || !exercise(&adapter))
    {
        io::printn("NRI NONE smoke test failed");
        return 1;
    }
    io::printfn("NRI v%d NONE passed with automatic and explicit adapter selection", nri::VERSION);
    return 0;
}
