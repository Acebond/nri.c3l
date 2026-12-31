// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

typedef Loader = void;
typedef LoaderFile = void;

alias LoaderBatch = ulong;

typedef LoaderSource = char;
const LoaderSource LOADER_SOURCE_FILE = (LoaderSource)0;
const LoaderSource LOADER_SOURCE_HOST_MEMORY = (LoaderSource)1;
const LoaderSource LOADER_SOURCE_MAX_NUM = (LoaderSource)2;

typedef LoaderDestination = char;
const LoaderDestination LOADER_DESTINATION_HOST_MEMORY = (LoaderDestination)0;
const LoaderDestination LOADER_DESTINATION_BUFFER = (LoaderDestination)1;
const LoaderDestination LOADER_DESTINATION_TEXTURE_REGION = (LoaderDestination)2;
const LoaderDestination LOADER_DESTINATION_TEXTURE_MIPS = (LoaderDestination)3;
const LoaderDestination LOADER_DESTINATION_SPARSE_TEXTURE_TILES = (LoaderDestination)4;
const LoaderDestination LOADER_DESTINATION_MAX_NUM = (LoaderDestination)5;

typedef LoaderPriority = char;
const LoaderPriority LOADER_PRIORITY_NORMAL = (LoaderPriority)0;
const LoaderPriority LOADER_PRIORITY_LOW = (LoaderPriority)1;
const LoaderPriority LOADER_PRIORITY_HIGH = (LoaderPriority)2;
const LoaderPriority LOADER_PRIORITY_REALTIME = (LoaderPriority)3;
const LoaderPriority LOADER_PRIORITY_MAX_NUM = (LoaderPriority)4;

typedef LoaderCompression = char;
const LoaderCompression LOADER_COMPRESSION_NONE = (LoaderCompression)0;
const LoaderCompression LOADER_COMPRESSION_GDEFLATE = (LoaderCompression)1;
const LoaderCompression LOADER_COMPRESSION_MAX_NUM = (LoaderCompression)2;

typedef LoaderDecompression = char;
const LoaderDecompression LOADER_DECOMPRESSION_AUTO = (LoaderDecompression)0;
const LoaderDecompression LOADER_DECOMPRESSION_GPU = (LoaderDecompression)1;
const LoaderDecompression LOADER_DECOMPRESSION_CPU = (LoaderDecompression)2;
const LoaderDecompression LOADER_DECOMPRESSION_MAX_NUM = (LoaderDecompression)3;

typedef LoaderDecompressionPath = char;
const LoaderDecompressionPath LOADER_DECOMPRESSION_PATH_NONE = (LoaderDecompressionPath)0;
const LoaderDecompressionPath LOADER_DECOMPRESSION_PATH_CPU = (LoaderDecompressionPath)1;
const LoaderDecompressionPath LOADER_DECOMPRESSION_PATH_CPU_MANUAL = (LoaderDecompressionPath)2;
const LoaderDecompressionPath LOADER_DECOMPRESSION_PATH_GPU_SHADER = (LoaderDecompressionPath)3;
const LoaderDecompressionPath LOADER_DECOMPRESSION_PATH_GPU_DRIVER = (LoaderDecompressionPath)4;
const LoaderDecompressionPath LOADER_DECOMPRESSION_PATH_MAX_NUM = (LoaderDecompressionPath)5;

struct LoaderDesc
{
    Queue* queue;
    LoaderSource source;
    LoaderPriority priority;
    LoaderDecompression decompression;
    uint queued_request_max_num;
    uint staging_buffer_size;
    bool enable_manual_decompression;
}

struct LoaderProps
{
    uint staging_buffer_size;
    uint queued_request_max_num;
}

struct LoaderHostMemoryDesc
{
    void* data;
    uint size;
}

struct LoaderBufferDesc
{
    Buffer* buffer;
    ulong offset;
    uint size;
}

struct LoaderTextureRegionDesc
{
    Texture* texture;
    TextureRegionDesc region;
}

struct LoaderTextureMipsDesc
{
    Texture* texture;
    Dim mip_offset;
    Dim mip_num;
    Dim layer_offset;
}

union LoaderRequestDescDst
{
    LoaderHostMemoryDesc host_memory;
    LoaderBufferDesc buffer;
    LoaderTextureRegionDesc texture_region;
    LoaderTextureMipsDesc texture_mips;
}

struct LoaderRequestDesc
{
    LoaderFile* src_file;
    ulong src_file_offset;
    void* src_data;
    uint src_size;
    LoaderCompression compression;
    uint decompressed_size;
    LoaderDestination dst_type;
    LoaderRequestDescDst dst;
    ulong cancellation_tag;
}

struct LoaderBatchDesc
{
    FenceSubmitDesc* wait_fence;
    LoaderRequestDesc* requests;
    uint request_num;
    FenceSubmitDesc* signal_fences;
    uint signal_fence_num;
}

struct LoaderBatchProps
{
    uint failed_request_num;
    uint canceled_request_num;
}

extern fn ulong get_loader_texture_data_layout(TextureDesc* texture_desc, Dim mip_offset, Dim mip_num, TextureDataLayoutDesc* data_layouts) @cname("nriGetLoaderTextureDataLayout");

alias CreateLoaderFn = fn Result(Device* device, LoaderDesc* loader_desc, Loader** loader);
alias DestroyLoaderFn = fn void(Loader* loader);
alias OpenLoaderFileFn = fn Result(Device* device, ZString path, LoaderFile** loader_file);
alias CloseLoaderFileFn = fn void(LoaderFile* loader_file);
alias GetLoaderFileSizeFn = fn ulong(LoaderFile* loader_file);
alias GetLoaderPropsFn = fn void(Loader* loader, LoaderProps* loader_props);
alias GetLoaderDecompressionPathFn = fn LoaderDecompressionPath(Loader* loader, LoaderCompression compression, LoaderDestination dst_type, TextureDesc* texture_desc);
alias SubmitLoaderBatchFn = fn Result(Loader* loader, LoaderBatchDesc* loader_batch_desc, LoaderBatch* loader_batch);
alias UpdateLoaderFn = fn Result(Loader* loader);
alias DecompressLoaderRequestFn = fn bool(Loader* loader);
alias GetLoaderBatchResultFn = fn Result(Loader* loader, LoaderBatch loader_batch);
alias GetLoaderBatchPropsFn = fn void(Loader* loader, LoaderBatch loader_batch, LoaderBatchProps* loader_batch_props);
alias CancelLoaderRequestsFn = fn void(Loader* loader, ulong mask, ulong value);

struct LoaderInterface
{
    CreateLoaderFn create_loader;
    DestroyLoaderFn destroy_loader;
    OpenLoaderFileFn open_loader_file;
    CloseLoaderFileFn close_loader_file;
    GetLoaderFileSizeFn get_loader_file_size;
    GetLoaderPropsFn get_loader_props;
    GetLoaderDecompressionPathFn get_loader_decompression_path;
    SubmitLoaderBatchFn submit_loader_batch;
    UpdateLoaderFn update_loader;
    DecompressLoaderRequestFn decompress_loader_request;
    GetLoaderBatchResultFn get_loader_batch_result;
    GetLoaderBatchPropsFn get_loader_batch_props;
    CancelLoaderRequestsFn cancel_loader_requests;
}
