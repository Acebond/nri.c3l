module smoke;

import nri;
import std::io;

const IDENTIFIER_SIZE = 32;

// NONE ignores instance data. Inspect the two packed words independently of the driver.
union InstanceLayout
{
    nri::TopLevelInstance data;
    uint[16] words;
}

fn bool test_instance_layout()
{
    InstanceLayout instance;
    instance.data.transform[2][3] = 1.0f;
    instance.data.instance_id = 0xabcdef;
    instance.data.mask = 0x81;
    instance.data.shader_binding_table_record_offset = 0x123456;
    instance.data.flags = nri::TOP_LEVEL_INSTANCE_BITS_FORCE_OPAQUE | nri::TOP_LEVEL_INSTANCE_BITS_TRIANGLE_CULL_DISABLE;
    return instance.words[11] == 0x3f800000 && instance.words[12] == 0x81abcdef && instance.words[13] == 0x05123456;
}

fn bool test_shader_table(nri::RayTracingInterface* rt, nri::Device* device, nri::Pipeline* pipeline)
{
    // NONE reports success without calculating the layout or writing identifiers.
    nri::ShaderBindingTableDesc table = { .raygen = { .shader_group_index = 0 } };
    nri::ShaderBindingTableLayout layout;
    char[IDENTIFIER_SIZE] bytes;
    bytes[0] = 0xa5;
    if (!succeeded(rt.get_shader_binding_table_layout(device, &table, &layout), "get shader table layout")) return false;
    if (!succeeded(rt.write_shader_group_identifiers(pipeline, 0, 1, IDENTIFIER_SIZE, &bytes), "write shader group")) return false;
    if (!succeeded(rt.write_shader_binding_table(pipeline, &table, IDENTIFIER_SIZE, &bytes), "write shader table")) return false;
    return !layout.size && bytes[0] == 0xa5;
}

fn bool test_ray_tracing(nri::CoreInterface* api, nri::Device* device, nri::CommandBuffer* cmd, nri::Buffer* inputs)
{
    nri::RayTracingInterface rt;
    if (!succeeded(nri::get_ray_tracing_interface(device, &rt), "get RayTracingInterface")) return false;
    if (api.get_device_desc(device).shader_stage.ray_tracing.shader_group_identifier_size != IDENTIFIER_SIZE) return false;
    if (!test_instance_layout())
    {
        io::printn("Incorrect TopLevelInstance byte layout");
        return false;
    }

    nri::PipelineLayoutDesc layout_desc = { .shader_stages = nri::STAGE_BITS_RAYGEN_SHADER };
    nri::PipelineLayout* layout;
    if (!succeeded(api.create_pipeline_layout(device, &layout_desc, &layout), "create ray tracing layout")) return false;
    defer api.destroy_pipeline_layout(layout);

    // No bytecode is consumed by the NONE pipeline.
    nri::ShaderDesc shader = { .stage = nri::STAGE_BITS_RAYGEN_SHADER, .entry_point_name = "raygen" };
    nri::ShaderLibraryDesc library = { .shaders = &shader, .shader_num = 1 };
    nri::ShaderGroupDesc group = { .shader_indices = { 1, 0, 0 } };
    nri::RayTracingPipelineDesc pipeline_desc = {
        .pipeline_layout = layout, .shader_library = &library, .shader_groups = &group,
        .shader_group_num = 1, .recursion_max_depth = 1
    };
    nri::Pipeline* pipeline;
    if (!succeeded(rt.create_ray_tracing_pipeline(device, &pipeline_desc, &pipeline), "create ray tracing pipeline") || !pipeline) return false;
    defer api.destroy_pipeline(pipeline);
    if (!test_shader_table(&rt, device, pipeline)) return false;

    nri::BottomLevelGeometryDesc geometry = {
        .type = nri::BOTTOM_LEVEL_GEOMETRY_TYPE_TRIANGLES,
        .triangles = {
            .vertex_buffer = nri::HAS_BUFFER, .vertex_num = 3, .vertex_stride = 12, .vertex_format = nri::FORMAT_RGB32_SFLOAT
        }
    };
    if ((usz)geometry.triangles.vertex_buffer != 1) return false;
    nri::AccelerationStructureDesc bottom = {
        .type = nri::ACCELERATION_STRUCTURE_TYPE_BOTTOM_LEVEL, .geometries = &geometry,
        .geometry_or_instance_num = 1, .flags = nri::ACCELERATION_STRUCTURE_BITS_ALLOW_UPDATE
    };
    nri::AccelerationStructureDesc top = { .type = nri::ACCELERATION_STRUCTURE_TYPE_TOP_LEVEL, .geometry_or_instance_num = 1 };
    nri::MicromapUsageDesc usage = { .triangle_num = 1, .format = nri::MICROMAP_FORMAT_OPACITY_2_STATE };
    nri::MicromapDesc map_desc = { .usages = &usage, .usage_num = 1, .flags = nri::MICROMAP_BITS_ALLOW_COMPACTION };
    nri::MemoryDesc as_memory, map_memory;
    rt.get_acceleration_structure_memory_desc2(device, &bottom, nri::MEMORY_LOCATION_DEVICE, &as_memory);
    rt.get_micromap_memory_desc2(device, &map_desc, nri::MEMORY_LOCATION_DEVICE, &map_memory);
    if (as_memory.size != 1 || map_memory.size != 1) return false;

    nri::AccelerationStructure* blas, tlas, clone;
    if (!succeeded(rt.create_committed_acceleration_structure(device, nri::MEMORY_LOCATION_DEVICE, 0, &bottom, &blas), "create BLAS") || !blas) return false;
    defer rt.destroy_acceleration_structure(blas);
    if (!succeeded(rt.create_placed_acceleration_structure(device, null, 0, &top, &tlas), "create TLAS") || !tlas) return false;
    defer rt.destroy_acceleration_structure(tlas);
    if (!succeeded(rt.create_placed_acceleration_structure(device, null, 0, &bottom, &clone), "create BLAS clone") || !clone) return false;
    defer rt.destroy_acceleration_structure(clone);
    nri::Descriptor* view;
    if (!succeeded(rt.create_acceleration_structure_descriptor(tlas, &view), "create TLAS descriptor") || !view) return false;
    defer api.destroy_descriptor(view);

    nri::Micromap* map, map_copy;
    if (!succeeded(rt.create_committed_micromap(device, nri::MEMORY_LOCATION_DEVICE, 0, &map_desc, &map), "create micromap") || !map) return false;
    defer rt.destroy_micromap(map);
    if (!succeeded(rt.create_placed_micromap(device, null, 0, &map_desc, &map_copy), "create micromap clone") || !map_copy) return false;
    defer rt.destroy_micromap(map_copy);

    if (!rt.get_acceleration_structure_buffer(blas) || !rt.get_micromap_buffer(map)) return false;
    if (rt.get_acceleration_structure_handle(blas) || rt.get_acceleration_structure_native_object(blas) || rt.get_micromap_native_object(map)) return false;
    if (rt.get_acceleration_structure_update_scratch_buffer_size(blas) || rt.get_acceleration_structure_build_scratch_buffer_size(blas)
        || rt.get_micromap_build_scratch_buffer_size(map)) return false;

    nri::QueryPoolDesc queries = { .query_type = nri::QUERY_TYPE_ACCELERATION_STRUCTURE_SIZE, .capacity = 1 };
    nri::QueryPool* sizes, map_sizes;
    if (!succeeded(api.create_query_pool(device, &queries, &sizes), "create AS queries")) return false;
    defer api.destroy_query_pool(sizes);
    queries.query_type = nri::QUERY_TYPE_MICROMAP_COMPACTED_SIZE;
    if (!succeeded(api.create_query_pool(device, &queries, &map_sizes), "create micromap queries")) return false;
    defer api.destroy_query_pool(map_sizes);
    nri::BufferDesc scratch_desc = { .size = 4096, .usage = nri::BUFFER_USAGE_BITS_SCRATCH };
    nri::Buffer* scratch;
    if (!succeeded(api.create_committed_buffer(device, nri::MEMORY_LOCATION_DEVICE, 0, &scratch_desc, &scratch), "create scratch")) return false;
    defer api.destroy_buffer(scratch);

    geometry.triangles.vertex_buffer = inputs;
    nri::BuildMicromapDesc build_map = { .dst = map, .data_buffer = inputs, .triangle_buffer = inputs, .scratch_buffer = scratch };
    nri::BuildBottomLevelAccelerationStructureDesc build_blas = {
        .dst = blas, .geometries = &geometry, .geometry_num = 1, .scratch_buffer = scratch
    };
    nri::BuildTopLevelAccelerationStructureDesc build_tlas = {
        .dst = tlas, .instance_buffer = inputs, .instance_num = 1, .scratch_buffer = scratch
    };
    nri::DispatchRaysDesc rays = {
        .raygen_shader_record = { .buffer = inputs, .size = IDENTIFIER_SIZE, .stride = IDENTIFIER_SIZE },
        .width = 1, .height = 1, .depth = 1
    };
    if (!succeeded(api.begin_command_buffer(cmd, null), "begin ray commands")) return false;
    rt.cmd_build_micromaps(cmd, &build_map, 1);
    rt.cmd_write_micromap_sizes(cmd, &map, 1, map_sizes, 0);
    rt.cmd_copy_micromap(cmd, map_copy, map, nri::COPY_MODE_CLONE);
    rt.cmd_build_bottom_level_acceleration_structures(cmd, &build_blas, 1);
    rt.cmd_build_top_level_acceleration_structures(cmd, &build_tlas, 1);
    rt.cmd_write_acceleration_structure_sizes(cmd, &blas, 1, sizes, 0);
    rt.cmd_copy_acceleration_structure(cmd, clone, blas, nri::COPY_MODE_CLONE);
    api.cmd_set_pipeline(cmd, pipeline);
    rt.cmd_dispatch_rays(cmd, &rays);
    rt.cmd_dispatch_rays_indirect(cmd, inputs, 0);
    return succeeded(api.end_command_buffer(cmd), "end ray commands");
}
