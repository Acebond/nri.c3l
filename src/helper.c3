// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

struct VideoMemoryInfo
{
    ulong budget_size;
    ulong usage_size;
}

struct TextureSubresourceUploadDesc
{
    void* slices;
    uint slice_num;
    uint row_pitch;
    uint slice_pitch;
}

struct TextureUploadDesc
{
    TextureSubresourceUploadDesc* subresources;
    Texture* texture;
    AccessLayoutStage after;
    PlaneBits planes;
}

struct BufferUploadDesc
{
    void* data;
    Buffer* buffer;
    AccessStage after;
}

struct FormatProps
{
    ZString name;
    Format format;
    char red_bits;
    char green_bits;
    char blue_bits;
    char alpha_bits;
    char stride;
    char block_width;
    char block_height;
    bool is_bgr;
    bool is_compressed;
    bool is_depth;
    bool is_exp_shared;
    bool is_float;
    bool is_packed;
    bool is_integer;
    bool is_norm;
    bool is_signed;
    bool is_srgb;
    bool is_stencil;
}

alias UploadDataFn = fn Result(Queue* queue, TextureUploadDesc* texture_upload_descs, uint texture_upload_desc_num, BufferUploadDesc* buffer_upload_descs, uint buffer_upload_desc_num);
alias QueryVideoMemoryInfoFn = fn Result(Device* device, MemoryLocation memory_location, VideoMemoryInfo* video_memory_info);

struct HelperInterface
{
    UploadDataFn upload_data;
    QueryVideoMemoryInfoFn query_video_memory_info;
}

extern fn Format convert_dxgi_format_to_nri(uint dxgi_format) @cname("nriConvertDXGIFormatToNRI");
extern fn Format convert_vk_format_to_nri(uint vk_format) @cname("nriConvertVKFormatToNRI");
extern fn uint convert_nri_format_to_dxgi(Format format) @cname("nriConvertNRIFormatToDXGI");
extern fn uint convert_nri_format_to_vk(Format format) @cname("nriConvertNRIFormatToVK");
extern fn FormatProps* get_format_props(Format format) @cname("nriGetFormatProps");
extern fn ZString get_graphics_api_string(GraphicsAPI graphics_api) @cname("nriGetGraphicsAPIString");
extern fn Format get_supported_depth_format(CoreInterface* core_interface, Device* device, uint min_bits, bool stencil) @cname("nriGetSupportedDepthFormat");
extern fn Result accumulate_descriptor_pool_desc(DescriptorPoolDesc* descriptor_pool_desc, DescriptorSetDesc* descriptor_set_desc, uint instance_num, uint variable_descriptor_num) @cname("nriAccumulateDescriptorPoolDesc");

struct PipelineLayoutSettingsDesc
{
    uint descriptor_set_num;
    uint descriptor_range_num;
    uint root_constant_size;
    uint root_descriptor_num;
    uint root_sampler_num;
    bool prefer_root_descriptors_over_constants;
    bool use_descriptor_heap;
    bool enable_d3d12_draw_parameters_emulation;
    bool enable_d3d12_draw_index_emulation;
}

extern fn PipelineLayoutSettingsDesc fit_pipeline_layout_settings_into_device_limits(DeviceDesc* device_desc, PipelineLayoutSettingsDesc* pipeline_layout_settings_desc) @cname("nriFitPipelineLayoutSettingsIntoDeviceLimits");
