// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

const uint SPARSE_TILE_SIZE = (uint)65536;

struct TextureSparseDesc
{
    Dim tile_width;
    Dim tile_height;
    Dim tile_depth;
    Dim standard_mip_num;
    Dim packed_mip_num;
    uint packed_tile_num;
}

struct BindSparseBufferMemoryDesc
{
    Buffer* buffer;
    ulong offset;
    ulong size;
    Memory* memory;
    ulong memory_offset;
    bool single_memory_tile;
}

struct BindSparseTextureMemoryDesc
{
    Texture* texture;
    TextureRegionDesc region;
    Memory* memory;
    ulong memory_offset;
    bool single_memory_tile;
}

struct BindSparseMemoryDesc
{
    FenceSubmitDesc* wait_fences;
    uint wait_fence_num;
    BindSparseBufferMemoryDesc* buffers;
    uint buffer_num;
    BindSparseTextureMemoryDesc* textures;
    uint texture_num;
    FenceSubmitDesc* signal_fences;
    uint signal_fence_num;
}

alias CreateSparseBufferFn = fn Result(Device* device, BufferDesc* buffer_desc, Buffer** buffer);
alias CreateSparseTextureFn = fn Result(Device* device, TextureDesc* texture_desc, Texture** texture);
alias GetSparseBufferMemoryDescFn = fn void(Buffer* buffer, MemoryDesc* memory_desc);
alias GetSparseTextureMemoryDescFn = fn void(Texture* texture, MemoryDesc* memory_desc);
alias GetTextureSparseDescFn = fn void(Texture* texture, TextureSparseDesc* texture_sparse_desc);
alias QueueBindSparseMemoryFn = fn Result(Queue* queue, BindSparseMemoryDesc* bind_sparse_memory_desc);

struct SparseInterface
{
    CreateSparseBufferFn create_sparse_buffer;
    CreateSparseTextureFn create_sparse_texture;
    GetSparseBufferMemoryDescFn get_sparse_buffer_memory_desc;
    GetSparseTextureMemoryDescFn get_sparse_texture_memory_desc;
    GetTextureSparseDescFn get_texture_sparse_desc;
    QueueBindSparseMemoryFn queue_bind_sparse_memory;
}
