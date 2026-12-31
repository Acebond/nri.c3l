// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

typedef AccelerationStructure = void;
typedef Micromap = void;
const Buffer* HAS_BUFFER = (Buffer*)1;

typedef RayTracingPipelineBits = char;
const RayTracingPipelineBits RAY_TRACING_PIPELINE_BITS_NONE = (RayTracingPipelineBits)0;
const RayTracingPipelineBits RAY_TRACING_PIPELINE_BITS_SKIP_TRIANGLES = (RayTracingPipelineBits)1;
const RayTracingPipelineBits RAY_TRACING_PIPELINE_BITS_SKIP_AABBS = (RayTracingPipelineBits)2;
const RayTracingPipelineBits RAY_TRACING_PIPELINE_BITS_ALLOW_MICROMAPS = (RayTracingPipelineBits)4;
const RayTracingPipelineBits RAY_TRACING_PIPELINE_BITS_FAIL_ON_CACHE_MISS = (RayTracingPipelineBits)8;

struct ShaderLibraryDesc
{
    ShaderDesc* shaders;
    uint shader_num;
}

struct ShaderGroupDesc
{
    uint[3] shader_indices;
}

struct ShaderRecordDesc
{
    uint register_index;
    uint register_space;
    uint size;
}

struct RayTracingPipelineDesc
{
    PipelineLayout* pipeline_layout;
    ShaderLibraryDesc* shader_library;
    ShaderGroupDesc* shader_groups;
    uint shader_group_num;
    uint recursion_max_depth;
    uint ray_payload_max_size;
    uint ray_hit_attribute_max_size;
    ShaderRecordDesc shader_record;
    RayTracingPipelineBits flags;
    Robustness robustness;
    PipelineCache* cache;
}

typedef MicromapFormat = ushort;
const MicromapFormat MICROMAP_FORMAT_OPACITY_2_STATE = (MicromapFormat)1;
const MicromapFormat MICROMAP_FORMAT_OPACITY_4_STATE = (MicromapFormat)2;
const MicromapFormat MICROMAP_FORMAT_MAX_NUM = (MicromapFormat)3;

typedef MicromapSpecialIndex = ichar;
const MicromapSpecialIndex MICROMAP_SPECIAL_INDEX_FULLY_TRANSPARENT = (MicromapSpecialIndex)-1;
const MicromapSpecialIndex MICROMAP_SPECIAL_INDEX_FULLY_OPAQUE = (MicromapSpecialIndex)-2;
const MicromapSpecialIndex MICROMAP_SPECIAL_INDEX_FULLY_UNKNOWN_TRANSPARENT = (MicromapSpecialIndex)-3;
const MicromapSpecialIndex MICROMAP_SPECIAL_INDEX_FULLY_UNKNOWN_OPAQUE = (MicromapSpecialIndex)-4;
const MicromapSpecialIndex MICROMAP_SPECIAL_INDEX_MAX_NUM = (MicromapSpecialIndex)-3;

typedef MicromapBits = char;
const MicromapBits MICROMAP_BITS_NONE = (MicromapBits)0;
const MicromapBits MICROMAP_BITS_ALLOW_COMPACTION = (MicromapBits)2;
const MicromapBits MICROMAP_BITS_PREFER_FAST_TRACE = (MicromapBits)4;
const MicromapBits MICROMAP_BITS_PREFER_FAST_BUILD = (MicromapBits)8;

struct MicromapUsageDesc
{
    uint triangle_num;
    ushort subdivision_level;
    MicromapFormat format;
}

struct MicromapDesc
{
    ulong optimized_size;
    MicromapUsageDesc* usages;
    uint usage_num;
    MicromapBits flags;
}

struct BuildMicromapDesc
{
    Micromap* dst;
    Buffer* data_buffer;
    ulong data_offset;
    Buffer* triangle_buffer;
    ulong triangle_offset;
    Buffer* scratch_buffer;
    ulong scratch_offset;
}

struct BottomLevelTrianglesMicromapDesc
{
    Micromap* micromap;
    Buffer* index_buffer;
    ulong index_offset;
    uint base_triangle;
    IndexType index_type;
}

struct MicromapTriangle
{
    uint data_offset;
    ushort subdivision_level;
    MicromapFormat format;
}

typedef BottomLevelGeometryType = char;
const BottomLevelGeometryType BOTTOM_LEVEL_GEOMETRY_TYPE_TRIANGLES = (BottomLevelGeometryType)0;
const BottomLevelGeometryType BOTTOM_LEVEL_GEOMETRY_TYPE_AABBS = (BottomLevelGeometryType)1;
const BottomLevelGeometryType BOTTOM_LEVEL_GEOMETRY_TYPE_MAX_NUM = (BottomLevelGeometryType)2;

typedef BottomLevelGeometryBits = char;
const BottomLevelGeometryBits BOTTOM_LEVEL_GEOMETRY_BITS_NONE = (BottomLevelGeometryBits)0;
const BottomLevelGeometryBits BOTTOM_LEVEL_GEOMETRY_BITS_OPAQUE_GEOMETRY = (BottomLevelGeometryBits)1;
const BottomLevelGeometryBits BOTTOM_LEVEL_GEOMETRY_BITS_NO_DUPLICATE_ANY_HIT_INVOCATION = (BottomLevelGeometryBits)2;

struct BottomLevelTrianglesDesc
{
    Buffer* vertex_buffer;
    ulong vertex_offset;
    uint vertex_num;
    ushort vertex_stride;
    Format vertex_format;
    Buffer* index_buffer;
    ulong index_offset;
    uint index_num;
    IndexType index_type;
    Buffer* transform_buffer;
    ulong transform_offset;
    BottomLevelTrianglesMicromapDesc* micromap;
}

struct BottomLevelAabbsDesc
{
    Buffer* buffer;
    ulong offset;
    uint num;
    uint stride;
}

struct BottomLevelGeometryDesc
{
    BottomLevelGeometryBits flags;
    BottomLevelGeometryType type;
    union
    {
        BottomLevelTrianglesDesc triangles;
        BottomLevelAabbsDesc aabbs;
    }
}

struct TransformMatrix
{
    float[4][3] matrix;
}

struct BottomLevelAabb
{
    float min_x;
    float min_y;
    float min_z;
    float max_x;
    float max_y;
    float max_z;
}

typedef TopLevelInstanceBits = uint;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_NONE = (TopLevelInstanceBits)0;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_TRIANGLE_CULL_DISABLE = (TopLevelInstanceBits)1;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_TRIANGLE_FLIP_FACING = (TopLevelInstanceBits)2;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_FORCE_OPAQUE = (TopLevelInstanceBits)4;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_FORCE_NON_OPAQUE = (TopLevelInstanceBits)8;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_FORCE_OPACITY_2_STATE = (TopLevelInstanceBits)16;
const TopLevelInstanceBits TOP_LEVEL_INSTANCE_BITS_DISABLE_MICROMAPS = (TopLevelInstanceBits)32;

struct TopLevelInstance
{
    float[4][3] transform;
    bitstruct : uint
    {
        uint instance_id : 0..23;
        uint mask : 24..31;
    }
    bitstruct : uint
    {
        uint shader_binding_table_record_offset : 0..23;
        TopLevelInstanceBits flags : 24..31;
    }
    ulong acceleration_structure_handle;
}

typedef AccelerationStructureType = char;
const AccelerationStructureType ACCELERATION_STRUCTURE_TYPE_TOP_LEVEL = (AccelerationStructureType)0;
const AccelerationStructureType ACCELERATION_STRUCTURE_TYPE_BOTTOM_LEVEL = (AccelerationStructureType)1;
const AccelerationStructureType ACCELERATION_STRUCTURE_TYPE_MAX_NUM = (AccelerationStructureType)2;

typedef AccelerationStructureBits = char;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_NONE = (AccelerationStructureBits)0;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_ALLOW_UPDATE = (AccelerationStructureBits)1;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_ALLOW_COMPACTION = (AccelerationStructureBits)2;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_ALLOW_DATA_ACCESS = (AccelerationStructureBits)4;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_ALLOW_MICROMAP_UPDATE = (AccelerationStructureBits)8;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_ALLOW_DISABLE_MICROMAPS = (AccelerationStructureBits)16;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_PREFER_FAST_TRACE = (AccelerationStructureBits)32;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_PREFER_FAST_BUILD = (AccelerationStructureBits)64;
const AccelerationStructureBits ACCELERATION_STRUCTURE_BITS_MINIMIZE_MEMORY = (AccelerationStructureBits)128;

struct AccelerationStructureDesc
{
    ulong optimized_size;
    BottomLevelGeometryDesc* geometries;
    uint geometry_or_instance_num;
    AccelerationStructureBits flags;
    AccelerationStructureType type;
}

struct BuildTopLevelAccelerationStructureDesc
{
    AccelerationStructure* dst;
    AccelerationStructure* src;
    uint instance_num;
    Buffer* instance_buffer;
    ulong instance_offset;
    Buffer* scratch_buffer;
    ulong scratch_offset;
}

struct BuildBottomLevelAccelerationStructureDesc
{
    AccelerationStructure* dst;
    AccelerationStructure* src;
    BottomLevelGeometryDesc* geometries;
    uint geometry_num;
    Buffer* scratch_buffer;
    ulong scratch_offset;
}

typedef CopyMode = char;
const CopyMode COPY_MODE_CLONE = (CopyMode)0;
const CopyMode COPY_MODE_COMPACT = (CopyMode)1;
const CopyMode COPY_MODE_MAX_NUM = (CopyMode)2;

struct ShaderRecord
{
    uint shader_group_index;
    void* data;
}

struct ShaderTableDesc
{
    ShaderRecord* records;
    uint record_num;
}

struct ShaderBindingTableDesc
{
    uint record_data_size;
    ShaderRecord raygen;
    ShaderTableDesc miss;
    ShaderTableDesc hit;
    ShaderTableDesc callable;
}

struct ShaderTableLayout
{
    ulong offset;
    ulong size;
    ulong stride;
}

struct ShaderBindingTableLayout
{
    ulong size;
    ShaderTableLayout raygen;
    ShaderTableLayout miss;
    ShaderTableLayout hit;
    ShaderTableLayout callable;
}

struct StridedBufferRegion
{
    Buffer* buffer;
    ulong offset;
    ulong size;
    ulong stride;
}

struct DispatchRaysDesc
{
    StridedBufferRegion raygen_shader_record;
    StridedBufferRegion miss_shader_binding_table;
    StridedBufferRegion hit_shader_binding_table;
    StridedBufferRegion callable_shader_binding_table;
    uint width;
    uint height;
    uint depth;
}

struct DispatchRaysIndirectDesc
{
    ulong raygen_shader_record_address;
    ulong raygen_shader_record_size;
    ulong miss_shader_binding_table_address;
    ulong miss_shader_binding_table_size;
    ulong miss_shader_binding_table_stride;
    ulong hit_shader_binding_table_address;
    ulong hit_shader_binding_table_size;
    ulong hit_shader_binding_table_stride;
    ulong callable_shader_binding_table_address;
    ulong callable_shader_binding_table_size;
    ulong callable_shader_binding_table_stride;
    uint width;
    uint height;
    uint depth;
}

alias CreateRayTracingPipelineFn = fn Result(Device* device, RayTracingPipelineDesc* ray_tracing_pipeline_desc, Pipeline** pipeline);
alias CreateAccelerationStructureDescriptorFn = fn Result(AccelerationStructure* acceleration_structure, Descriptor** descriptor);
alias GetAccelerationStructureHandleFn = fn ulong(AccelerationStructure* acceleration_structure);
alias GetAccelerationStructureUpdateScratchBufferSizeFn = fn ulong(AccelerationStructure* acceleration_structure);
alias GetAccelerationStructureBuildScratchBufferSizeFn = fn ulong(AccelerationStructure* acceleration_structure);
alias GetMicromapBuildScratchBufferSizeFn = fn ulong(Micromap* micromap);
alias GetAccelerationStructureBufferFn = fn Buffer*(AccelerationStructure* acceleration_structure);
alias GetMicromapBufferFn = fn Buffer*(Micromap* micromap);
alias DestroyAccelerationStructureFn = fn void(AccelerationStructure* acceleration_structure);
alias DestroyMicromapFn = fn void(Micromap* micromap);
alias GetAccelerationStructureMemoryDesc2Fn = fn void(Device* device, AccelerationStructureDesc* acceleration_structure_desc, MemoryLocation memory_location, MemoryDesc* memory_desc);
alias GetMicromapMemoryDesc2Fn = fn void(Device* device, MicromapDesc* micromap_desc, MemoryLocation memory_location, MemoryDesc* memory_desc);
alias CreateCommittedAccelerationStructureFn = fn Result(Device* device, MemoryLocation memory_location, float priority, AccelerationStructureDesc* acceleration_structure_desc, AccelerationStructure** acceleration_structure);
alias CreateCommittedMicromapFn = fn Result(Device* device, MemoryLocation memory_location, float priority, MicromapDesc* micromap_desc, Micromap** micromap);
alias CreatePlacedAccelerationStructureFn = fn Result(Device* device, Memory* memory, ulong offset, AccelerationStructureDesc* acceleration_structure_desc, AccelerationStructure** acceleration_structure);
alias CreatePlacedMicromapFn = fn Result(Device* device, Memory* memory, ulong offset, MicromapDesc* micromap_desc, Micromap** micromap);
alias WriteShaderGroupIdentifiersFn = fn Result(Pipeline* pipeline, uint base_shader_group_index, uint shader_group_num, uint dst_stride, void* dst);
alias GetShaderBindingTableLayoutFn = fn Result(Device* device, ShaderBindingTableDesc* desc, ShaderBindingTableLayout* layout);
alias WriteShaderBindingTableFn = fn Result(Pipeline* pipeline, ShaderBindingTableDesc* desc, ulong dst_size, void* dst);
alias CmdBuildMicromapsFn = fn void(CommandBuffer* command_buffer, BuildMicromapDesc* build_micromap_descs, uint build_micromap_desc_num);
alias CmdWriteMicromapSizesFn = fn void(CommandBuffer* command_buffer, Micromap** micromaps, uint micromap_num, QueryPool* query_pool, uint query_pool_offset);
alias CmdCopyMicromapFn = fn void(CommandBuffer* command_buffer, Micromap* dst, Micromap* src, CopyMode copy_mode);
alias CmdBuildTopLevelAccelerationStructuresFn = fn void(CommandBuffer* command_buffer, BuildTopLevelAccelerationStructureDesc* build_top_level_acceleration_structure_descs, uint build_top_level_acceleration_structure_desc_num);
alias CmdBuildBottomLevelAccelerationStructuresFn = fn void(CommandBuffer* command_buffer, BuildBottomLevelAccelerationStructureDesc* build_bottom_level_acceleration_structure_descs, uint build_bottom_level_acceleration_structure_desc_num);
alias CmdWriteAccelerationStructureSizesFn = fn void(CommandBuffer* command_buffer, AccelerationStructure** acceleration_structures, uint acceleration_structure_num, QueryPool* query_pool, uint query_pool_offset);
alias CmdCopyAccelerationStructureFn = fn void(CommandBuffer* command_buffer, AccelerationStructure* dst, AccelerationStructure* src, CopyMode copy_mode);
alias CmdDispatchRaysFn = fn void(CommandBuffer* command_buffer, DispatchRaysDesc* dispatch_rays_desc);
alias CmdDispatchRaysIndirectFn = fn void(CommandBuffer* command_buffer, Buffer* buffer, ulong offset);
alias GetAccelerationStructureNativeObjectFn = fn ulong(AccelerationStructure* acceleration_structure);
alias GetMicromapNativeObjectFn = fn ulong(Micromap* micromap);

struct RayTracingInterface
{
    CreateRayTracingPipelineFn create_ray_tracing_pipeline;
    CreateAccelerationStructureDescriptorFn create_acceleration_structure_descriptor;
    GetAccelerationStructureHandleFn get_acceleration_structure_handle;
    GetAccelerationStructureUpdateScratchBufferSizeFn get_acceleration_structure_update_scratch_buffer_size;
    GetAccelerationStructureBuildScratchBufferSizeFn get_acceleration_structure_build_scratch_buffer_size;
    GetMicromapBuildScratchBufferSizeFn get_micromap_build_scratch_buffer_size;
    GetAccelerationStructureBufferFn get_acceleration_structure_buffer;
    GetMicromapBufferFn get_micromap_buffer;
    DestroyAccelerationStructureFn destroy_acceleration_structure;
    DestroyMicromapFn destroy_micromap;
    GetAccelerationStructureMemoryDesc2Fn get_acceleration_structure_memory_desc2;
    GetMicromapMemoryDesc2Fn get_micromap_memory_desc2;
    CreateCommittedAccelerationStructureFn create_committed_acceleration_structure;
    CreateCommittedMicromapFn create_committed_micromap;
    CreatePlacedAccelerationStructureFn create_placed_acceleration_structure;
    CreatePlacedMicromapFn create_placed_micromap;
    WriteShaderGroupIdentifiersFn write_shader_group_identifiers;
    GetShaderBindingTableLayoutFn get_shader_binding_table_layout;
    WriteShaderBindingTableFn write_shader_binding_table;
    CmdBuildMicromapsFn cmd_build_micromaps;
    CmdWriteMicromapSizesFn cmd_write_micromap_sizes;
    CmdCopyMicromapFn cmd_copy_micromap;
    CmdBuildTopLevelAccelerationStructuresFn cmd_build_top_level_acceleration_structures;
    CmdBuildBottomLevelAccelerationStructuresFn cmd_build_bottom_level_acceleration_structures;
    CmdWriteAccelerationStructureSizesFn cmd_write_acceleration_structure_sizes;
    CmdCopyAccelerationStructureFn cmd_copy_acceleration_structure;
    CmdDispatchRaysFn cmd_dispatch_rays;
    CmdDispatchRaysIndirectFn cmd_dispatch_rays_indirect;
    GetAccelerationStructureNativeObjectFn get_acceleration_structure_native_object;
    GetMicromapNativeObjectFn get_micromap_native_object;
}
