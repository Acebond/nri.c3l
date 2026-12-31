// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

typedef Streamer = void;

alias StreamerCopyBatch = ulong;

struct StreamerDesc
{
    MemoryLocation constant_buffer_memory_location;
    ulong constant_buffer_size;
    MemoryLocation dynamic_buffer_memory_location;
    BufferDesc dynamic_buffer_desc;
    uint queued_frame_num;
    ulong host_data_capacity;
}

struct StreamBufferDataDesc
{
    DataSize* data_chunks;
    uint data_chunk_num;
    uint placement_alignment;
    StreamerCopyBatch copy_batch;
    Buffer* dst_buffer;
    ulong dst_offset;
}

struct StreamTextureDataDesc
{
    void* data;
    uint data_row_pitch;
    uint data_slice_pitch;
    StreamerCopyBatch copy_batch;
    Texture* dst_texture;
    TextureRegionDesc dst_region;
}

alias CreateStreamerFn = fn Result(Device* device, StreamerDesc* streamer_desc, Streamer** streamer);
alias DestroyStreamerFn = fn void(Streamer* streamer);
alias GetStreamerConstantBufferFn = fn Buffer*(Streamer* streamer);
alias StreamConstantDataFn = fn ulong(Streamer* streamer, void* data, uint data_size);
alias StreamHostDataFn = fn void*(Streamer* streamer, void* data, ulong data_size, uint placement_alignment);
alias BeginStreamerCopyBatchFn = fn StreamerCopyBatch(Streamer* streamer);
alias StreamBufferDataFn = fn BufferOffset(Streamer* streamer, StreamBufferDataDesc* stream_buffer_data_desc);
alias StreamTextureDataFn = fn BufferOffset(Streamer* streamer, StreamTextureDataDesc* stream_texture_data_desc);
alias CmdCopyStreamedDataFn = fn void(CommandBuffer* command_buffer, Streamer* streamer, StreamerCopyBatch copy_batch);
alias EndStreamerFrameFn = fn void(Streamer* streamer);

struct StreamerInterface
{
    CreateStreamerFn create_streamer;
    DestroyStreamerFn destroy_streamer;
    GetStreamerConstantBufferFn get_streamer_constant_buffer;
    StreamConstantDataFn stream_constant_data;
    StreamHostDataFn stream_host_data;
    BeginStreamerCopyBatchFn begin_streamer_copy_batch;
    StreamBufferDataFn stream_buffer_data;
    StreamTextureDataFn stream_texture_data;
    CmdCopyStreamedDataFn cmd_copy_streamed_data;
    EndStreamerFrameFn end_streamer_frame;
}
