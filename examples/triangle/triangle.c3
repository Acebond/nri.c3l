module triangle;

import nri;
import std::core::mem;
import std::core::string;
import std::gfx;
import std::io;
import std::math;

const WIDTH = 960;
const HEIGHT = 640;
const ROW_BYTES = WIDTH * 4;
const IMAGE_BYTES = ROW_BYTES * HEIGHT;

excuse NRI_FAILED, INVALID_BACK_BUFFER, WRONG_PIXELS;

struct Vertex
{
    float[2] position;
    float[3] color;
}

struct BackBuffer
{
    nri::Texture* texture;
    nri::Descriptor* view;
    nri::Fence* release;
}

struct Renderer
{
    nri::GraphicsAPI backend;
    nri::CoreInterface api;
    nri::HelperInterface helper;
    nri::SwapChainInterface swap;
    nri::Device* device;
    nri::Queue* queue;
    nri::SwapChain* chain;
    BackBuffer[] buffers;
    nri::Format format;
    nri::PipelineLayout* layout;
    nri::Pipeline* pipeline;
    nri::Buffer* vertices;
    nri::Buffer* readback;
    nri::CommandAllocator* allocator;
    nri::CommandBuffer* commands;
    nri::Fence* acquire;
}

fn void? check(nri::Result result, String operation)
{
    if (result == nri::SUCCESS) return;
    io::printfn("%s failed with NRI result %d", operation, (int)result);
    return NRI_FAILED~;
}

fn void? Renderer.create_pipeline(&r)
{
    nri::PipelineLayoutDesc layout_desc = {
        .shader_stages = nri::STAGE_BITS_VERTEX_SHADER | nri::STAGE_BITS_FRAGMENT_SHADER
    };
    check(r.api.create_pipeline_layout(r.device, &layout_desc, &r.layout), "CreatePipelineLayout")!;

    char[] vs, ps;
    switch (r.backend)
    {
        case nri::GRAPHICS_API_D3D11:
            vs = $embed("build/triangle.vs.dxbc");
            ps = $embed("build/triangle.ps.dxbc");
        case nri::GRAPHICS_API_D3D12:
            vs = $embed("build/triangle.vs.dxil");
            ps = $embed("build/triangle.ps.dxil");
        case nri::GRAPHICS_API_VK:
            vs = $embed("build/triangle.vs.spv");
            ps = $embed("build/triangle.ps.spv");
        default:
            return NRI_FAILED~;
    }
    nri::ShaderDesc[2] shaders = {
        { .stage = nri::STAGE_BITS_VERTEX_SHADER, .bytecode = vs.ptr, .size = (ulong)vs.len, .entry_point_name = "vs_main" },
        { .stage = nri::STAGE_BITS_FRAGMENT_SHADER, .bytecode = ps.ptr, .size = (ulong)ps.len, .entry_point_name = "ps_main" }
    };
    nri::VertexAttributeDesc[2] attributes = {
        { .d3d = { .semantic_name = "POSITION" }, .vk = { .location = 0 }, .format = nri::FORMAT_RG32_SFLOAT },
        { .d3d = { .semantic_name = "COLOR" }, .vk = { .location = 1 }, .format = nri::FORMAT_RGB32_SFLOAT,
          .offset = $reflect(Vertex.color).offset }
    };
    nri::VertexStreamDesc stream = { .stride = Vertex::size };
    nri::VertexInputDesc input = {
        .attributes = &attributes[0], .attribute_num = attributes.len,
        .streams = &stream, .stream_num = 1
    };
    nri::ColorAttachmentDesc color = { .format = r.format, .color_write_mask = nri::COLOR_WRITE_BITS_RGBA };
    nri::GraphicsPipelineDesc desc = {
        .pipeline_layout = r.layout,
        .vertex_input = &input,
        .input_assembly = { .topology = nri::TOPOLOGY_TRIANGLE_LIST },
        .output_merger = { .colors = &color, .color_num = 1 },
        .shaders = &shaders[0], .shader_num = shaders.len
    };
    check(r.api.create_graphics_pipeline(r.device, &desc, &r.pipeline), "CreateGraphicsPipeline")!;
}

fn void? Renderer.upload_vertices(&r)
{
    Vertex[3] data = {
        { {  0.00f,  0.72f }, { 1.00f, 0.30f, 0.18f } },
        { {  0.46f, -0.48f }, { 0.46f, 0.22f, 1.00f } },
        { { -0.46f, -0.48f }, { 0.03f, 0.97f, 0.84f } }
    };
    nri::BufferDesc desc = { .size = Vertex::size * data.len, .usage = nri::BUFFER_USAGE_BITS_VERTEX };
    check(r.api.create_committed_buffer(r.device, nri::MEMORY_LOCATION_DEVICE, 0, &desc, &r.vertices), "Create vertex buffer")!;
    nri::BufferUploadDesc upload = {
        .data = &data, .buffer = r.vertices,
        .after = { .access = nri::ACCESS_BITS_VERTEX_BUFFER, .stages = nri::STAGE_BITS_VERTEX_SHADER }
    };
    check(r.helper.upload_data(r.queue, null, 0, &upload, 1), "UploadData")!;
}

fn void? Renderer.init(&r, void* hwnd, nri::GraphicsAPI backend, bool verify)
{
    r.backend = backend;
    nri::DeviceCreationDesc device_desc = { .graphics_api = backend, .enable_nri_validation = true };
    if (backend == nri::GRAPHICS_API_D3D12) device_desc.d3d12_agility_sdk_path = ".\\AgilitySDK\\";
    check(nri::create_device(&device_desc, &r.device), "CreateDevice")!;
    check(nri::get_core_interface(r.device, &r.api), "CoreInterface")!;
    check(nri::get_helper_interface(r.device, &r.helper), "HelperInterface")!;
    check(nri::get_swap_chain_interface(r.device, &r.swap), "SwapChainInterface")!;
    check(r.api.get_queue(r.device, nri::QUEUE_TYPE_GRAPHICS, 0, &r.queue), "GetQueue")!;

    nri::SwapChainDesc chain_desc = {
        .window = { .windows = { .hwnd = hwnd } },
        .queue = r.queue, .width = WIDTH, .height = HEIGHT, .texture_num = 2,
        .format = nri::SWAP_CHAIN_FORMAT_BT709_G22_8BIT, .flags = nri::SWAP_CHAIN_BITS_VSYNC
    };
    check(r.swap.create_swap_chain(r.device, &chain_desc, &r.chain), "CreateSwapChain")!;

    // D3D11 exposes one logical image. Vulkan and D3D12 rotate through the returned images.
    uint count;
    nri::Texture** textures = r.swap.get_swap_chain_textures(r.chain, &count);
    if (textures == null || count == 0 || textures[0] == null) return INVALID_BACK_BUFFER~;
    r.format = r.api.get_texture_desc(textures[0]).format;
    r.buffers = mem::new_array(BackBuffer, count);
    nri::FenceDesc semaphore = { .initial_value = nri::SWAPCHAIN_SEMAPHORE };
    foreach (i, &buffer : r.buffers)
    {
        buffer.texture = textures[i];
        nri::TextureViewDesc view_desc = {
            .texture = buffer.texture, .type = nri::TEXTURE_VIEW_COLOR_ATTACHMENT, .format = r.format,
            .mip_num = 1, .layer_num = 1
        };
        check(r.api.create_texture_view(&view_desc, &buffer.view), "CreateTextureView")!;
        // Reacquiring this image guarantees that presentation consumed its previous signal.
        check(r.api.create_fence(r.device, &semaphore, &buffer.release), "Create release semaphore")!;
    }
    check(r.api.create_fence(r.device, &semaphore, &r.acquire), "Create acquire semaphore")!;
    r.create_pipeline()!;
    r.upload_vertices()!;
    check(r.api.create_command_allocator(r.queue, &r.allocator), "CreateCommandAllocator")!;
    check(r.api.create_command_buffer(r.allocator, &r.commands), "CreateCommandBuffer")!;
    if (verify)
    {
        if (r.format != nri::FORMAT_RGBA8_UNORM && r.format != nri::FORMAT_BGRA8_UNORM &&
            r.format != nri::FORMAT_RGBA8_SRGB && r.format != nri::FORMAT_BGRA8_SRGB) return INVALID_BACK_BUFFER~;
        nri::BufferDesc desc = { .size = IMAGE_BYTES };
        check(r.api.create_committed_buffer(r.device, nri::MEMORY_LOCATION_HOST_READBACK, 0, &desc, &r.readback), "Create readback buffer")!;
    }
}

fn void Renderer.transition(&r, nri::Texture* target, nri::AccessLayoutStage before, nri::AccessLayoutStage after)
{
    nri::TextureBarrierDesc texture = {
        .texture = target, .before = before, .after = after, .mip_num = 1, .layer_num = 1
    };
    nri::BarrierDesc barrier = { .textures = &texture, .texture_num = 1 };
    r.api.cmd_barrier(r.commands, &barrier);
}

fn void? Renderer.draw(&r)
{
    uint index;
    check(r.swap.acquire_next_texture(r.chain, r.acquire, &index), "AcquireNextTexture")!;
    if (index >= r.buffers.len) return INVALID_BACK_BUFFER~;
    BackBuffer* buffer = &r.buffers[index];

    nri::CommandBuffer* cmd = r.commands;
    r.api.reset_command_allocator(r.allocator);
    check(r.api.begin_command_buffer(cmd, null), "BeginCommandBuffer")!;
    nri::AccessLayoutStage color = {
        .access = nri::ACCESS_BITS_COLOR_ATTACHMENT, .layout = nri::LAYOUT_COLOR_ATTACHMENT,
        .stages = nri::STAGE_BITS_COLOR_ATTACHMENT
    };
    r.transition(buffer.texture, { .layout = nri::LAYOUT_UNDEFINED }, color);

    nri::AttachmentDesc attachment = {
        .descriptor = buffer.view, .load_op = nri::LOAD_OP_CLEAR, .store_op = nri::STORE_OP_STORE,
        .clear_value = { .color = { .f = { 0.045f, 0.065f, 0.12f, 1.0f } } }
    };
    nri::RenderingDesc rendering = { .colors = &attachment, .color_num = 1 };
    nri::Viewport viewport = { .width = WIDTH, .height = HEIGHT, .depth_max = 1.0f };
    nri::Rect scissor = { .width = WIDTH, .height = HEIGHT };
    nri::VertexBufferDesc vertex_buffer = { .buffer = r.vertices, .stride = Vertex::size };
    nri::DrawDesc draw = { .vertex_num = 3, .instance_num = 1 };

    r.api.cmd_begin_rendering(cmd, &rendering);
    r.api.cmd_set_viewports(cmd, &viewport, 1);
    r.api.cmd_set_scissors(cmd, &scissor, 1);
    r.api.cmd_set_pipeline_layout(cmd, nri::BIND_POINT_GRAPHICS, r.layout);
    r.api.cmd_set_pipeline(cmd, r.pipeline);
    r.api.cmd_set_vertex_buffers(cmd, 0, &vertex_buffer, 1);
    r.api.cmd_draw(cmd, &draw);
    r.api.cmd_end_rendering(cmd);

    if (r.readback != null)
    {
        nri::AccessLayoutStage copy = {
            .access = nri::ACCESS_BITS_COPY_SOURCE, .layout = nri::LAYOUT_COPY_SOURCE, .stages = nri::STAGE_BITS_COPY
        };
        r.transition(buffer.texture, color, copy);
        nri::TextureDataLayoutDesc layout = { .row_pitch = ROW_BYTES, .slice_pitch = IMAGE_BYTES };
        nri::TextureRegionDesc region = { .width = WIDTH, .height = HEIGHT, .depth = 1 };
        r.api.cmd_readback_texture_to_buffer(cmd, r.readback, &layout, buffer.texture, &region);
        color = copy;
    }
    r.transition(buffer.texture, color, { .layout = nri::LAYOUT_PRESENT, .stages = nri::STAGE_BITS_NONE });
    check(r.api.end_command_buffer(cmd), "EndCommandBuffer")!;

    nri::FenceSubmitDesc wait = { .fence = r.acquire, .stages = nri::STAGE_BITS_COLOR_ATTACHMENT };
    nri::FenceSubmitDesc signal = { .fence = buffer.release };
    nri::QueueSubmitDesc submit = {
        .command_buffers = &cmd, .command_buffer_num = 1,
        .wait_fences = &wait, .wait_fence_num = 1,
        .signal_fences = &signal, .signal_fence_num = 1
    };
    check(r.api.queue_submit(r.queue, &submit), "QueueSubmit")!;
    check(r.swap.queue_present(r.chain, buffer.release, 0), "QueuePresent")!;
    // One frame in flight keeps allocator and semaphore reuse simple.
    check(r.api.queue_wait_idle(r.queue), "QueueWaitIdle")!;
    if (r.readback != null) r.verify_pixels()!;
}

// Compare in linear RGB even when the swap chain stores BGRA or sRGB pixels.
fn bool matches(char* pixel, nri::FormatProps* props, float[3] expected)
{
    foreach (i, value : expected)
    {
        float channel = (float)pixel[props.is_bgr ? 2 - i : i] / 255.0f;
        if (props.is_srgb)
        {
            channel = channel <= 0.04045f ? channel / 12.92f : math::pow((channel + 0.055f) / 1.055f, 2.4f);
        }
        if (math::abs(channel - value) > 0.015f)
        {
            io::printfn("Readback mismatch in channel %d of %s, expected %.3f, got %.3f",
                        i, props.name.str_view(), value, channel);
            return false;
        }
    }
    return true;
}

fn void? Renderer.verify_pixels(&r)
{
    char* pixels = (char*)r.api.map_buffer(r.readback, 0, IMAGE_BYTES);
    if (pixels == null) return WRONG_PIXELS~;
    defer r.api.unmap_buffer(r.readback);

    char* top = pixels + 160 * ROW_BYTES + 480 * 4;
    char* left = pixels + 430 * ROW_BYTES + 320 * 4;
    char* right = pixels + 430 * ROW_BYTES + 640 * 4;
    nri::FormatProps* props = nri::get_format_props(r.format);
    // Expected colors interpolated at the three pixel centers.
    if (!matches(pixels, props, { 0.045f, 0.065f, 0.120f }) ||
        !matches(top, props, { 0.861f, 0.354f, 0.317f }) ||
        !matches(left, props, { 0.174f, 0.833f, 0.779f }) ||
        !matches(right, props, { 0.486f, 0.289f, 0.895f }))
    {
        return WRONG_PIXELS~;
    }
}

fn void Renderer.destroy(&r)
{
    if (r.queue != null) r.api.queue_wait_idle(r.queue);
    if (r.commands != null) r.api.destroy_command_buffer(r.commands);
    if (r.allocator != null) r.api.destroy_command_allocator(r.allocator);
    if (r.acquire != null) r.api.destroy_fence(r.acquire);
    if (r.readback != null) r.api.destroy_buffer(r.readback);
    if (r.vertices != null) r.api.destroy_buffer(r.vertices);
    if (r.pipeline != null) r.api.destroy_pipeline(r.pipeline);
    if (r.layout != null) r.api.destroy_pipeline_layout(r.layout);
    foreach (buffer : r.buffers)
    {
        if (buffer.release != null) r.api.destroy_fence(buffer.release);
        if (buffer.view != null) r.api.destroy_descriptor(buffer.view);
    }
    mem::free(r.buffers);
    if (r.chain != null) r.swap.destroy_swap_chain(r.chain);
    if (r.device != null) nri::destroy_device(r.device);
}

fn void? run(nri::GraphicsAPI backend, bool verify)
{
    String name = backend == nri::GRAPHICS_API_VK ? "Vulkan" : nri::get_graphics_api_string(backend).str_view();
    io::printfn("Rendering with %s", name);
    gfx::init("NriTriangle")!;
    defer gfx::finalize();
    String title = string::tformat("NRI Triangle  /  C3 + %s", name);
    GfxWindow* window = gfx::create_window(title, 0, 0, WIDTH, HEIGHT, { .center, .no_resize })!;
    defer window.destroy();

    Renderer renderer;
    defer renderer.destroy();
    renderer.init(window.get_src().window, backend, verify)!;

    uint frames;
    while (true)
    {
        while (try event = gfx::poll()) {}
        if (window.should_close() || gfx::is_key_pressed(ESCAPE)) break;
        if (window.is_minimized())
        {
            (void)gfx::wait(gfx::WAIT_FOREVER);
            continue;
        }

        renderer.draw()!;
        if (verify && ++frames == 4)
        {
            io::printfn("Verified four %s frames (%s)", name, nri::get_format_props(renderer.format).name.str_view());
            return;
        }
    }
    if (verify) return WRONG_PIXELS~;
}

fn int main(String[] args)
{
    const USAGE = "Usage: triangle [--api d3d11|d3d12|vulkan] [--verify] (default: d3d11)";
    nri::GraphicsAPI backend = nri::GRAPHICS_API_D3D11;
    bool verify;
    for (sz i = 1; i < args.len; i++)
    {
        String arg = args[i];
        if (arg == "--help" || arg == "-h")
        {
            io::printn(USAGE);
            return 0;
        }
        if (arg == "--verify")
        {
            verify = true;
            continue;
        }
        String api;
        if (arg == "--api" && i + 1 < args.len)
        {
            api = args[++i];
        }
        else if (arg.starts_with("--api="))
        {
            api = arg[6..];
        }
        else
        {
            io::printn(USAGE);
            return 2;
        }
        switch (api.to_lower_tcopy())
        {
            case "d3d11": backend = nri::GRAPHICS_API_D3D11;
            case "d3d12": backend = nri::GRAPHICS_API_D3D12;
            case "vk":
            case "vulkan": backend = nri::GRAPHICS_API_VK;
            default:
                io::printfn("Unknown graphics API '%s'", api);
                io::printn(USAGE);
                return 2;
        }
    }
    if (catch err = run(backend, verify))
    {
        io::printfn("Triangle failed: %s", err);
        return 1;
    }
    return 0;
}
