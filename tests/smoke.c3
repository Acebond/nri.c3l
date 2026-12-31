module smoke;

import nri;
import std::io;

$assert nri::SWAPCHAIN_SEMAPHORE == ulong::max;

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

fn bool test_swap_chain(nri::CoreInterface* api, nri::Device* device, nri::Queue* queue)
{
    nri::SwapChainInterface swap;
    if (!succeeded(nri::get_swap_chain_interface(device, &swap), "get SwapChainInterface")) return false;

    // NONE accepts a windowless swap chain and returns a single dummy texture.
    nri::SwapChainDesc desc = {
        .queue = queue, .width = 64, .height = 64, .texture_num = 2,
        .format = nri::SWAP_CHAIN_FORMAT_BT709_G22_8BIT
    };
    nri::SwapChain* chain;
    if (!succeeded(swap.create_swap_chain(device, &desc, &chain), "create swap chain")) return false;
    defer swap.destroy_swap_chain(chain);

    uint count;
    nri::Texture** textures = swap.get_swap_chain_textures(chain, &count);
    if (textures == null || count != 1 || textures[0] == null) return false;

    nri::FenceDesc semaphore = { .initial_value = nri::SWAPCHAIN_SEMAPHORE };
    nri::Fence* acquire;
    nri::Fence* release;
    if (!succeeded(api.create_fence(device, &semaphore, &acquire), "create acquire semaphore")) return false;
    defer api.destroy_fence(acquire);
    if (!succeeded(api.create_fence(device, &semaphore, &release), "create release semaphore")) return false;
    defer api.destroy_fence(release);

    uint index = uint::max;
    if (!succeeded(swap.acquire_next_texture(chain, acquire, &index), "acquire") || index >= count) return false;
    if (!succeeded(swap.queue_present(chain, release, 0), "present")) return false;
    nri::DisplayRefreshInfo refresh;
    return swap.get_display_refresh_info(chain, &refresh) == nri::UNSUPPORTED;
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
    nri::HelperInterface helper;
    if (!succeeded(nri::get_helper_interface(device, &helper), "get HelperInterface")) return false;
    nri::VideoMemoryInfo memory;
    if (!succeeded(helper.query_video_memory_info(device, nri::MEMORY_LOCATION_DEVICE, &memory), "query memory")) return false;
    char[4096] data;
    nri::BufferUploadDesc upload = {
        .buffer = buffer, .data = &data,
        .after = { .access = nri::ACCESS_BITS_VERTEX_BUFFER, .stages = nri::STAGE_BITS_VERTEX_SHADER }
    };
    if (!succeeded(helper.upload_data(queue, null, 0, &upload, 1), "upload buffer")) return false;
    nri::FormatProps* props = nri::get_format_props(nri::FORMAT_RGBA8_UNORM);
    if (props == null || props.format != nri::FORMAT_RGBA8_UNORM || props.stride != 4) return false;

    // Also exercise the helper export that returns a structure by value.
    nri::PipelineLayoutSettingsDesc request = {
        .descriptor_set_num = 1, .root_constant_size = 16, .use_descriptor_heap = true
    };
    nri::PipelineLayoutSettingsDesc fitted = nri::fit_pipeline_layout_settings_into_device_limits(info, &request);
    if (fitted.descriptor_set_num != 0 || fitted.root_constant_size != 16 || !fitted.use_descriptor_heap) return false;

    if (!test_swap_chain(&api, device, queue)) return false;
    if (!test_extensions(&api, device, queue, buffer)) return false;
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
    io::printn("Verified Core, Helper, SwapChain, DescriptorHeap, Streamer, Loader, Sparse, MeshShader and RayTracing");
    return 0;
}
