// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

typedef Message = char;
const Message MESSAGE_INFO = (Message)0;
const Message MESSAGE_WARNING = (Message)1;
const Message MESSAGE_ERROR = (Message)2;
const Message MESSAGE_MAX_NUM = (Message)3;

typedef DeviceLostInfoLevel = char;
const DeviceLostInfoLevel DEVICE_LOST_INFO_LEVEL_NONE = (DeviceLostInfoLevel)0;
const DeviceLostInfoLevel DEVICE_LOST_INFO_LEVEL_BASIC = (DeviceLostInfoLevel)1;
const DeviceLostInfoLevel DEVICE_LOST_INFO_LEVEL_VERBOSE = (DeviceLostInfoLevel)2;
const DeviceLostInfoLevel DEVICE_LOST_INFO_LEVEL_MAX_NUM = (DeviceLostInfoLevel)3;

struct DeviceLostDump
{
    void* data;
    ulong size;
}

alias AllocateFn = fn void*(void* user_arg, usz size, usz alignment);
alias ReallocateFn = fn void*(void* user_arg, void* memory, usz size, usz alignment);
alias FreeFn = fn void(void* user_arg, void* memory);

struct AllocationCallbacks
{
    AllocateFn allocate;
    ReallocateFn reallocate;
    FreeFn free;
    void* user_arg;
    bool disable3rd_party_allocation_callbacks;
}

alias MessageCallbackFn = fn void(Message message_type, ZString file, uint line, ZString message, void* user_arg);
alias AbortExecutionFn = fn void(void* user_arg);

struct CallbackInterface
{
    MessageCallbackFn message_callback;
    AbortExecutionFn abort_execution;
    void* user_arg;
}

struct VKBindingOffsets
{
    uint s_register;
    uint t_register;
    uint b_register;
    uint u_register;
}

struct VKExtensions
{
    ZString* instance_extensions;
    uint instance_extension_num;
    ZString* device_extensions;
    uint device_extension_num;
}

struct QueueFamilyDesc
{
    float* queue_priorities;
    uint queue_num;
    QueueType queue_type;
}

struct D3D12ExperimentalFeaturesDesc
{
    void* features;
    uint feature_num;
    void* configuration_data;
    uint* configuration_sizes;
}

struct DeviceCreationDesc
{
    GraphicsAPI graphics_api;
    Robustness robustness;
    DeviceLostInfoLevel device_lost_info_level;
    AdapterDesc* adapter_desc;
    CallbackInterface callback_interface;
    AllocationCallbacks allocation_callbacks;
    QueueFamilyDesc* queue_families;
    uint queue_family_num;
    D3D12ExperimentalFeaturesDesc d3d12_experimental_features;
    uint d3d_shader_ext_register;
    uint d3d_zero_buffer_size;
    ZString d3d12_agility_sdk_path;
    VKBindingOffsets vk_binding_offsets;
    VKExtensions vk_extensions;
    void* vk_instance_create_info_next;
    bool enable_nri_validation;
    bool enable_graphics_api_validation;
    bool enable_d3d11_command_buffer_emulation;
    bool enable_d3d12_ray_tracing_validation;
    bool enable_d3d12_gpu_based_validation;
    bool enable_vk_synchronization_validation;
    bool enable_memory_zero_initialization;
    bool disable_vk_ray_tracing;
    bool disable_d3d12_enhanced_barriers;
    bool disable_d3d12_break_on_error;
}

extern fn Result enumerate_adapters(AdapterDesc* adapter_descs, uint* adapter_desc_num, GraphicsAPI desired_graphics_apis) @cname("nriEnumerateAdapters");
extern fn Result set_d3d12_agility_sdk_path(ZString d3d12_agility_sdk_path) @cname("nriSetD3D12AgilitySdkPath");
extern fn Result create_device(DeviceCreationDesc* device_creation_desc, Device** device) @cname("nriCreateDevice");
extern fn void destroy_device(Device* device) @cname("nriDestroyDevice");
extern fn void report_live_objects() @cname("nriReportLiveObjects");
extern fn Result report_device_lost_info(Device* device, DeviceLostDump* device_lost_dump) @cname("nriReportDeviceLostInfo");
