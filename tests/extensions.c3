module smoke;

import nri;
import std::io;

$assert nri::SPARSE_TILE_SIZE == 65536;
$assert nri::StreamerCopyBatch::size == 8;
$assert nri::LoaderBatch::size == 8;

fn bool test_descriptor_heap(nri::CoreInterface* api, nri::Device* device, nri::CommandBuffer* cmd, nri::Texture* texture)
{
    nri::DescriptorHeapInterface heaps;
    if (!succeeded(nri::get_descriptor_heap_interface(device, &heaps), "get DescriptorHeapInterface")) return false;

    nri::DescriptorHeapDesc desc = { .resource_descriptor_num = 2, .sampler_descriptor_num = 1 };
    nri::DescriptorHeap* heap;
    if (!succeeded(heaps.create_descriptor_heap(device, &desc, &heap), "create descriptor heap") || !heap) return false;
    defer heaps.destroy_descriptor_heap(heap);

    nri::TextureViewDesc view_desc = {
        .texture = texture, .type = nri::TEXTURE_VIEW_TEXTURE, .format = nri::FORMAT_RGBA8_UNORM,
        .mip_num = 1, .layer_num = 1
    };
    nri::Descriptor* view;
    if (!succeeded(api.create_texture_view(&view_desc, &view), "create texture view")) return false;
    defer api.destroy_descriptor(view);
    nri::SamplerDesc sampler_desc;
    nri::Descriptor* sampler;
    if (!succeeded(api.create_sampler(device, &sampler_desc, &sampler), "create sampler")) return false;
    defer api.destroy_descriptor(sampler);

    nri::WriteResourceDescriptorsDesc resource_write = { .resource = view, .descriptor_index = 1 };
    nri::WriteSamplerDescriptorsDesc sampler_write = { .sampler = sampler };
    if (!succeeded(heaps.write_resource_descriptors(heap, &resource_write, 1), "write resource")) return false;
    if (!succeeded(heaps.write_sampler_descriptors(heap, &sampler_write, 1), "write sampler")) return false;

    if (!succeeded(api.begin_command_buffer(cmd, null), "begin heap commands")) return false;
    heaps.cmd_set_descriptor_heap(cmd, heap);
    return succeeded(api.end_command_buffer(cmd), "end heap commands");
}

fn bool test_streamer(nri::CoreInterface* api, nri::Device* device, nri::CommandBuffer* cmd,
                      nri::Buffer* buffer, nri::Texture* texture)
{
    nri::StreamerInterface streams;
    if (!succeeded(nri::get_streamer_interface(device, &streams), "get StreamerInterface")) return false;

    nri::StreamerDesc desc = {
        .constant_buffer_memory_location = nri::MEMORY_LOCATION_HOST_UPLOAD,
        .constant_buffer_size = 4096,
        .dynamic_buffer_memory_location = nri::MEMORY_LOCATION_HOST_UPLOAD,
        .dynamic_buffer_desc = { .size = 4096 },
        .queued_frame_num = 1, .host_data_capacity = 256
    };
    nri::Streamer* streamer;
    if (!succeeded(streams.create_streamer(device, &desc, &streamer), "create streamer") || !streamer) return false;
    defer streams.destroy_streamer(streamer);

    uint value = 42;
    if (!streams.get_streamer_constant_buffer(streamer)) return false;
    if (streams.stream_constant_data(streamer, &value, uint::size) != 0) return false;
    if (streams.stream_host_data(streamer, &value, uint::size, 4) != null) return false;

    nri::StreamerCopyBatch batch = streams.begin_streamer_copy_batch(streamer);
    if (!batch) return false;
    nri::DataSize chunk = { .data = &value, .size = uint::size };
    nri::StreamBufferDataDesc bytes = {
        .data_chunks = &chunk, .data_chunk_num = 1, .placement_alignment = 4,
        .copy_batch = batch, .dst_buffer = buffer
    };
    nri::StreamTextureDataDesc texels = {
        .data = &value, .copy_batch = batch, .dst_texture = texture,
        .dst_region = { .width = 1, .height = 1, .depth = 1 }
    };

    // NONE returns empty BufferOffset values and never copies the payload.
    nri::BufferOffset a = streams.stream_buffer_data(streamer, &bytes);
    nri::BufferOffset b = streams.stream_texture_data(streamer, &texels);
    if (a.buffer || a.offset || b.buffer || b.offset) return false;
    if (!succeeded(api.begin_command_buffer(cmd, null), "begin streamed copy")) return false;
    streams.cmd_copy_streamed_data(cmd, streamer, batch);
    if (!succeeded(api.end_command_buffer(cmd), "end streamed copy")) return false;
    streams.end_streamer_frame(streamer);
    return true;
}

fn bool test_loader(nri::Device* device, nri::Queue* queue)
{
    // Unlike the NONE dispatch table, this export computes real padded mip layouts.
    nri::TextureDesc texture = {
        .type = nri::TEXTURE_TYPE_TEXTURE_2D, .format = nri::FORMAT_RGBA8_UNORM,
        .width = 4, .height = 4, .mip_num = 2
    };
    nri::TextureDataLayoutDesc[2] layouts;
    ulong size = nri::get_loader_texture_data_layout(&texture, 0, nri::REMAINING, &layouts[0]);
    if (layouts[0].row_pitch != 256 || layouts[0].slice_pitch != 1024 || layouts[1].offset != 1024) return false;
    if (size != 1024 + 256 + 8 || nri::get_loader_texture_data_layout(&texture, 2, 1, null) != 0) return false;

    nri::LoaderInterface loaders;
    if (!succeeded(nri::get_loader_interface(device, &loaders), "get LoaderInterface")) return false;
    nri::LoaderFile* file;
    if (!succeeded(loaders.open_loader_file(device, "dummy.bin", &file), "open NONE file") || !file) return false;
    defer loaders.close_loader_file(file);
    if (loaders.get_loader_file_size(file) != ulong::max) return false;

    nri::LoaderDesc desc = {
        .queue = queue, .source = nri::LOADER_SOURCE_HOST_MEMORY, .queued_request_max_num = 8,
        .decompression = nri::LOADER_DECOMPRESSION_CPU, .enable_manual_decompression = true
    };
    nri::Loader* loader;
    if (!succeeded(loaders.create_loader(device, &desc, &loader), "create loader") || !loader) return false;
    defer loaders.destroy_loader(loader);
    nri::LoaderProps props;
    loaders.get_loader_props(loader, &props);
    if (props.queued_request_max_num != 4032 || props.staging_buffer_size != uint::max) return false;
    nri::LoaderDecompressionPath path = loaders.get_loader_decompression_path(
        loader, nri::LOADER_COMPRESSION_GDEFLATE, nri::LOADER_DESTINATION_HOST_MEMORY, null);
    if (path != nri::LOADER_DECOMPRESSION_PATH_CPU || loaders.decompress_loader_request(loader)) return false;

    uint src = 123;
    uint dst;
    nri::LoaderRequestDesc request = {
        .src_data = &src, .src_size = uint::size, .dst_type = nri::LOADER_DESTINATION_HOST_MEMORY,
        .dst = { .host_memory = { .data = &dst, .size = uint::size } }
    };
    nri::LoaderBatchDesc batch_desc = { .requests = &request, .request_num = 1 };
    nri::LoaderBatch batch;
    if (!succeeded(loaders.submit_loader_batch(loader, &batch_desc, &batch), "submit loader batch") || !batch) return false;
    loaders.cancel_loader_requests(loader, ulong::max, 1);
    if (!succeeded(loaders.update_loader(loader), "update loader")) return false;
    if (!succeeded(loaders.get_loader_batch_result(loader, batch), "loader batch result")) return false;
    nri::LoaderBatchProps result;
    loaders.get_loader_batch_props(loader, batch, &result);
    return result.failed_request_num == 0 && result.canceled_request_num == 0;
}

fn bool test_sparse(nri::CoreInterface* api, nri::Device* device, nri::Queue* queue)
{
    nri::SparseInterface sparse;
    if (!succeeded(nri::get_sparse_interface(device, &sparse), "get SparseInterface")) return false;

    nri::BufferDesc buffer_desc = { .size = nri::SPARSE_TILE_SIZE, .usage = nri::BUFFER_USAGE_BITS_SHADER_RESOURCE };
    nri::Buffer* buffer;
    if (!succeeded(sparse.create_sparse_buffer(device, &buffer_desc, &buffer), "create sparse buffer") || !buffer) return false;
    defer api.destroy_buffer(buffer);
    nri::TextureDesc texture_desc = {
        .type = nri::TEXTURE_TYPE_TEXTURE_2D, .usage = nri::TEXTURE_USAGE_BITS_SHADER_RESOURCE,
        .format = nri::FORMAT_RGBA8_UNORM, .width = 128, .height = 128, .sample_num = 1
    };
    nri::Texture* texture;
    if (!succeeded(sparse.create_sparse_texture(device, &texture_desc, &texture), "create sparse texture") || !texture) return false;
    defer api.destroy_texture(texture);

    nri::MemoryDesc buffer_memory, texture_memory;
    sparse.get_sparse_buffer_memory_desc(buffer, &buffer_memory);
    sparse.get_sparse_texture_memory_desc(texture, &texture_memory);
    if (!buffer_memory.size || !texture_memory.size) return false;
    nri::TextureSparseDesc tiles;
    sparse.get_texture_sparse_desc(texture, &tiles);
    if (tiles.tile_width != 1 || tiles.tile_height != 1 || tiles.tile_depth != 1) return false;

    // A null memory handle unbinds tiles.
    nri::BindSparseBufferMemoryDesc bytes = { .buffer = buffer, .size = nri::SPARSE_TILE_SIZE };
    nri::BindSparseTextureMemoryDesc region = { .texture = texture, .region = { .width = 1, .height = 1, .depth = 1 } };
    nri::BindSparseMemoryDesc bindings = { .buffers = &bytes, .buffer_num = 1, .textures = &region, .texture_num = 1 };
    if (!succeeded(sparse.queue_bind_sparse_memory(queue, &bindings), "unbind sparse tiles")) return false;
    return succeeded(api.queue_wait_idle(queue), "wait for sparse bindings");
}

fn bool test_mesh_shader(nri::CoreInterface* api, nri::Device* device, nri::CommandBuffer* cmd, nri::Buffer* args)
{
    nri::MeshShaderInterface mesh;
    if (!succeeded(nri::get_mesh_shader_interface(device, &mesh), "get MeshShaderInterface")) return false;

    nri::DrawMeshTasksDesc draw = { .x = 2, .y = 1, .z = 1 };
    if (!succeeded(api.begin_command_buffer(cmd, null), "begin mesh commands")) return false;
    mesh.cmd_draw_mesh_tasks(cmd, &draw);
    mesh.cmd_draw_mesh_tasks_indirect(cmd, args, 0, 1, nri::DrawMeshTasksDesc::size, null, 0);
    return succeeded(api.end_command_buffer(cmd), "end mesh commands");
}

fn bool test_extensions(nri::CoreInterface* api, nri::Device* device, nri::Queue* queue, nri::Buffer* buffer)
{
    nri::DeviceDesc* info = api.get_device_desc(device);
    if (!info.features.descriptor_heap || !info.features.loader || !info.tiers.sparse_resources)
    {
        io::printn("Expected descriptor heap, loader and sparse support in the NONE test build");
        return false;
    }

    nri::TextureDesc desc = {
        .type = nri::TEXTURE_TYPE_TEXTURE_2D, .usage = nri::TEXTURE_USAGE_BITS_SHADER_RESOURCE,
        .format = nri::FORMAT_RGBA8_UNORM, .width = 1, .height = 1
    };
    nri::Texture* texture;
    if (!succeeded(api.create_committed_texture(device, nri::MEMORY_LOCATION_DEVICE, 0, &desc, &texture), "create texture")) return false;
    defer api.destroy_texture(texture);
    nri::CommandAllocator* allocator;
    if (!succeeded(api.create_command_allocator(queue, &allocator), "create command allocator")) return false;
    defer api.destroy_command_allocator(allocator);
    nri::CommandBuffer* cmd;
    if (!succeeded(api.create_command_buffer(allocator, &cmd), "create command buffer")) return false;
    defer api.destroy_command_buffer(cmd);

    if (!test_descriptor_heap(api, device, cmd, texture)) return false;
    api.reset_command_allocator(allocator);
    if (!test_streamer(api, device, cmd, buffer, texture)) return false;
    if (!test_loader(device, queue)) return false;
    if (!test_sparse(api, device, queue)) return false;

    if (!info.features.mesh_shader || info.tiers.ray_tracing < 3 || !info.features.get_memory_desc2)
    {
        io::printn("Expected mesh shaders, ray tracing with micromaps and memory queries on NONE");
        return false;
    }
    nri::BufferDesc args_desc = {
        .size = 4096, .usage = nri::BUFFER_USAGE_BITS_ARGUMENT | nri::BUFFER_USAGE_BITS_SHADER_BINDING_TABLE
            | nri::BUFFER_USAGE_BITS_ACCELERATION_STRUCTURE_BUILD_INPUT | nri::BUFFER_USAGE_BITS_MICROMAP_BUILD_INPUT
    };
    nri::Buffer* args;
    if (!succeeded(api.create_committed_buffer(device, nri::MEMORY_LOCATION_DEVICE, 0, &args_desc, &args), "create inputs")) return false;
    defer api.destroy_buffer(args);
    api.reset_command_allocator(allocator);
    if (!test_mesh_shader(api, device, cmd, args)) return false;
    api.reset_command_allocator(allocator);
    return test_ray_tracing(api, device, cmd, args);
}
