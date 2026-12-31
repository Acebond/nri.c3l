// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

typedef DescriptorHeap = void;

struct DescriptorHeapDesc
{
    uint resource_descriptor_num;
    uint sampler_descriptor_num;
}

struct WriteResourceDescriptorsDesc
{
    Descriptor* resource;
    uint descriptor_index;
}

struct WriteSamplerDescriptorsDesc
{
    Descriptor* sampler;
    uint descriptor_index;
}

alias CreateDescriptorHeapFn = fn Result(Device* device, DescriptorHeapDesc* descriptor_heap_desc, DescriptorHeap** descriptor_heap);
alias DestroyDescriptorHeapFn = fn void(DescriptorHeap* descriptor_heap);
alias WriteResourceDescriptorsFn = fn Result(DescriptorHeap* descriptor_heap, WriteResourceDescriptorsDesc* write_descs, uint write_desc_num);
alias WriteSamplerDescriptorsFn = fn Result(DescriptorHeap* descriptor_heap, WriteSamplerDescriptorsDesc* write_descs, uint write_desc_num);
alias CmdSetDescriptorHeapFn = fn void(CommandBuffer* command_buffer, DescriptorHeap* descriptor_heap);

struct DescriptorHeapInterface
{
    CreateDescriptorHeapFn create_descriptor_heap;
    DestroyDescriptorHeapFn destroy_descriptor_heap;
    WriteResourceDescriptorsFn write_resource_descriptors;
    WriteSamplerDescriptorsFn write_sampler_descriptors;
    CmdSetDescriptorHeapFn cmd_set_descriptor_heap;
}
