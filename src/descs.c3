// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

typedef Fence = void;
typedef Queue = void;
typedef Memory = void;
typedef Buffer = void;
typedef Device = void;
typedef Texture = void;
typedef Pipeline = void;
typedef SwapChain = void;
typedef QueryPool = void;
typedef Descriptor = void;
typedef CommandBuffer = void;
typedef DescriptorSet = void;
typedef DescriptorPool = void;
typedef PipelineLayout = void;
typedef PipelineCache = void;
typedef CommandAllocator = void;

alias Sample = char;
alias Dim = ushort;
alias Object = void;

struct Uid
{
    ulong low;
    ulong high;
}

struct Dim2
{
    Dim w;
    Dim h;
}

struct Float2
{
    float x;
    float y;
}

const uint BGRA_UNUSED = (uint)0;
const uint ALL = (uint)0;
const Dim WHOLE_SIZE = (Dim)0;
const Dim REMAINING = (Dim)0;
const Queue* EXTERNAL_QUEUE = (Queue*)1;

typedef GraphicsAPI = char;
const GraphicsAPI GRAPHICS_API_ALL = (GraphicsAPI)0;
const GraphicsAPI GRAPHICS_API_NONE = (GraphicsAPI)1;
const GraphicsAPI GRAPHICS_API_D3D11 = (GraphicsAPI)2;
const GraphicsAPI GRAPHICS_API_D3D12 = (GraphicsAPI)4;
const GraphicsAPI GRAPHICS_API_VK = (GraphicsAPI)8;
const GraphicsAPI GRAPHICS_API_WGPU = (GraphicsAPI)16;
const GraphicsAPI GRAPHICS_API_METAL = (GraphicsAPI)32;

typedef Result = ichar;
const Result EXT_ERROR = (Result)-5;
const Result NOT_READY = (Result)-4;
const Result DEVICE_LOST = (Result)-3;
const Result OUT_OF_DATE = (Result)-2;
const Result INVALID_SDK = (Result)-1;
const Result SUCCESS = (Result)0;
const Result FAILURE = (Result)1;
const Result INVALID_ARGUMENT = (Result)2;
const Result OUT_OF_MEMORY = (Result)3;
const Result UNSUPPORTED = (Result)4;
const Result RESULT_MAX_NUM = (Result)5;

struct Viewport
{
    float x;
    float y;
    float width;
    float height;
    float depth_min;
    float depth_max;
    bool origin_bottom_left;
}

struct Rect
{
    short x;
    short y;
    Dim width;
    Dim height;
}

struct Color32f
{
    float x;
    float y;
    float z;
    float w;
}

struct Color32ui
{
    uint x;
    uint y;
    uint z;
    uint w;
}

struct Color32i
{
    int x;
    int y;
    int z;
    int w;
}

struct DepthStencil
{
    float depth;
    char stencil;
}

union Color
{
    Color32f f;
    Color32ui ui;
    Color32i i;
}

union ClearValue
{
    DepthStencil depth_stencil;
    Color color;
}

struct SampleLocation
{
    ichar x;
    ichar y;
}

struct BufferOffset
{
    Buffer* buffer;
    ulong offset;
}

struct DataSize
{
    void* data;
    ulong size;
}

typedef Format = char;
const Format FORMAT_UNKNOWN = (Format)0;
const Format FORMAT_R8_UNORM = (Format)1;
const Format FORMAT_R8_SNORM = (Format)2;
const Format FORMAT_R8_UINT = (Format)3;
const Format FORMAT_R8_SINT = (Format)4;
const Format FORMAT_RG8_UNORM = (Format)5;
const Format FORMAT_RG8_SNORM = (Format)6;
const Format FORMAT_RG8_UINT = (Format)7;
const Format FORMAT_RG8_SINT = (Format)8;
const Format FORMAT_BGRA8_UNORM = (Format)9;
const Format FORMAT_BGRA8_SRGB = (Format)10;
const Format FORMAT_RGBA8_UNORM = (Format)11;
const Format FORMAT_RGBA8_SRGB = (Format)12;
const Format FORMAT_RGBA8_SNORM = (Format)13;
const Format FORMAT_RGBA8_UINT = (Format)14;
const Format FORMAT_RGBA8_SINT = (Format)15;
const Format FORMAT_R16_UNORM = (Format)16;
const Format FORMAT_R16_SNORM = (Format)17;
const Format FORMAT_R16_UINT = (Format)18;
const Format FORMAT_R16_SINT = (Format)19;
const Format FORMAT_R16_SFLOAT = (Format)20;
const Format FORMAT_RG16_UNORM = (Format)21;
const Format FORMAT_RG16_SNORM = (Format)22;
const Format FORMAT_RG16_UINT = (Format)23;
const Format FORMAT_RG16_SINT = (Format)24;
const Format FORMAT_RG16_SFLOAT = (Format)25;
const Format FORMAT_RGBA16_UNORM = (Format)26;
const Format FORMAT_RGBA16_SNORM = (Format)27;
const Format FORMAT_RGBA16_UINT = (Format)28;
const Format FORMAT_RGBA16_SINT = (Format)29;
const Format FORMAT_RGBA16_SFLOAT = (Format)30;
const Format FORMAT_R32_UINT = (Format)31;
const Format FORMAT_R32_SINT = (Format)32;
const Format FORMAT_R32_SFLOAT = (Format)33;
const Format FORMAT_RG32_UINT = (Format)34;
const Format FORMAT_RG32_SINT = (Format)35;
const Format FORMAT_RG32_SFLOAT = (Format)36;
const Format FORMAT_RGB32_UINT = (Format)37;
const Format FORMAT_RGB32_SINT = (Format)38;
const Format FORMAT_RGB32_SFLOAT = (Format)39;
const Format FORMAT_RGBA32_UINT = (Format)40;
const Format FORMAT_RGBA32_SINT = (Format)41;
const Format FORMAT_RGBA32_SFLOAT = (Format)42;
const Format FORMAT_B5_G6_R5_UNORM = (Format)43;
const Format FORMAT_B5_G5_R5_A1_UNORM = (Format)44;
const Format FORMAT_B4_G4_R4_A4_UNORM = (Format)45;
const Format FORMAT_R10_G10_B10_A2_UNORM = (Format)46;
const Format FORMAT_R10_G10_B10_A2_UINT = (Format)47;
const Format FORMAT_R11_G11_B10_UFLOAT = (Format)48;
const Format FORMAT_R9_G9_B9_E5_UFLOAT = (Format)49;
const Format FORMAT_NV12_UNORM = (Format)50;
const Format FORMAT_P010_UNORM = (Format)51;
const Format FORMAT_P016_UNORM = (Format)52;
const Format FORMAT_BC1_RGBA_UNORM = (Format)53;
const Format FORMAT_BC1_RGBA_SRGB = (Format)54;
const Format FORMAT_BC2_RGBA_UNORM = (Format)55;
const Format FORMAT_BC2_RGBA_SRGB = (Format)56;
const Format FORMAT_BC3_RGBA_UNORM = (Format)57;
const Format FORMAT_BC3_RGBA_SRGB = (Format)58;
const Format FORMAT_BC4_R_UNORM = (Format)59;
const Format FORMAT_BC4_R_SNORM = (Format)60;
const Format FORMAT_BC5_RG_UNORM = (Format)61;
const Format FORMAT_BC5_RG_SNORM = (Format)62;
const Format FORMAT_BC6H_RGB_UFLOAT = (Format)63;
const Format FORMAT_BC6H_RGB_SFLOAT = (Format)64;
const Format FORMAT_BC7_RGBA_UNORM = (Format)65;
const Format FORMAT_BC7_RGBA_SRGB = (Format)66;
const Format FORMAT_ETC2_RGB8_UNORM = (Format)67;
const Format FORMAT_ETC2_RGB8_SRGB = (Format)68;
const Format FORMAT_ETC2_RGB8_A1_UNORM = (Format)69;
const Format FORMAT_ETC2_RGB8_A1_SRGB = (Format)70;
const Format FORMAT_ETC2_RGB8_A8_UNORM = (Format)71;
const Format FORMAT_ETC2_RGB8_A8_SRGB = (Format)72;
const Format FORMAT_ETC2_R11_UNORM = (Format)73;
const Format FORMAT_ETC2_R11_SNORM = (Format)74;
const Format FORMAT_ETC2_R11_G11_UNORM = (Format)75;
const Format FORMAT_ETC2_R11_G11_SNORM = (Format)76;
const Format FORMAT_ASTC_4X4_UNORM = (Format)77;
const Format FORMAT_ASTC_4X4_SRGB = (Format)78;
const Format FORMAT_ASTC_5X4_UNORM = (Format)79;
const Format FORMAT_ASTC_5X4_SRGB = (Format)80;
const Format FORMAT_ASTC_5X5_UNORM = (Format)81;
const Format FORMAT_ASTC_5X5_SRGB = (Format)82;
const Format FORMAT_ASTC_6X5_UNORM = (Format)83;
const Format FORMAT_ASTC_6X5_SRGB = (Format)84;
const Format FORMAT_ASTC_6X6_UNORM = (Format)85;
const Format FORMAT_ASTC_6X6_SRGB = (Format)86;
const Format FORMAT_ASTC_8X5_UNORM = (Format)87;
const Format FORMAT_ASTC_8X5_SRGB = (Format)88;
const Format FORMAT_ASTC_8X6_UNORM = (Format)89;
const Format FORMAT_ASTC_8X6_SRGB = (Format)90;
const Format FORMAT_ASTC_8X8_UNORM = (Format)91;
const Format FORMAT_ASTC_8X8_SRGB = (Format)92;
const Format FORMAT_ASTC_10X5_UNORM = (Format)93;
const Format FORMAT_ASTC_10X5_SRGB = (Format)94;
const Format FORMAT_ASTC_10X6_UNORM = (Format)95;
const Format FORMAT_ASTC_10X6_SRGB = (Format)96;
const Format FORMAT_ASTC_10X8_UNORM = (Format)97;
const Format FORMAT_ASTC_10X8_SRGB = (Format)98;
const Format FORMAT_ASTC_10X10_UNORM = (Format)99;
const Format FORMAT_ASTC_10X10_SRGB = (Format)100;
const Format FORMAT_ASTC_12X10_UNORM = (Format)101;
const Format FORMAT_ASTC_12X10_SRGB = (Format)102;
const Format FORMAT_ASTC_12X12_UNORM = (Format)103;
const Format FORMAT_ASTC_12X12_SRGB = (Format)104;
const Format FORMAT_D16_UNORM = (Format)105;
const Format FORMAT_D32_SFLOAT = (Format)106;
const Format FORMAT_D24_UNORM_S8_UINT = (Format)107;
const Format FORMAT_D32_SFLOAT_S8_UINT = (Format)108;
const Format FORMAT_MAX_NUM = (Format)109;

typedef PlaneBits = char;
const PlaneBits PLANE_BITS_ALL = (PlaneBits)0;
const PlaneBits PLANE_BITS_NONE = (PlaneBits)128;
const PlaneBits PLANE_BITS_COLOR = (PlaneBits)1;
const PlaneBits PLANE_BITS_DEPTH = (PlaneBits)2;
const PlaneBits PLANE_BITS_STENCIL = (PlaneBits)4;
const PlaneBits PLANE_BITS_PLANE_0 = (PlaneBits)8;
const PlaneBits PLANE_BITS_PLANE_1 = (PlaneBits)16;
const PlaneBits PLANE_BITS_PLANE_2 = (PlaneBits)32;
const PlaneBits PLANE_BITS_PLANE_Y = (PlaneBits)8;
const PlaneBits PLANE_BITS_PLANE_UV = (PlaneBits)16;

typedef FormatSupportBits = uint;
const FormatSupportBits FORMAT_SUPPORT_BITS_UNSUPPORTED = (FormatSupportBits)0;
const FormatSupportBits FORMAT_SUPPORT_BITS_TEXTURE = (FormatSupportBits)1;
const FormatSupportBits FORMAT_SUPPORT_BITS_STORAGE_TEXTURE = (FormatSupportBits)2;
const FormatSupportBits FORMAT_SUPPORT_BITS_STORAGE_TEXTURE_ATOMICS = (FormatSupportBits)4;
const FormatSupportBits FORMAT_SUPPORT_BITS_COLOR_ATTACHMENT = (FormatSupportBits)8;
const FormatSupportBits FORMAT_SUPPORT_BITS_DEPTH_STENCIL_ATTACHMENT = (FormatSupportBits)16;
const FormatSupportBits FORMAT_SUPPORT_BITS_BLEND = (FormatSupportBits)32;
const FormatSupportBits FORMAT_SUPPORT_BITS_MULTISAMPLE_2X = (FormatSupportBits)64;
const FormatSupportBits FORMAT_SUPPORT_BITS_MULTISAMPLE_4X = (FormatSupportBits)128;
const FormatSupportBits FORMAT_SUPPORT_BITS_MULTISAMPLE_8X = (FormatSupportBits)256;
const FormatSupportBits FORMAT_SUPPORT_BITS_MULTISAMPLE_RESOLVE = (FormatSupportBits)512;
const FormatSupportBits FORMAT_SUPPORT_BITS_BUFFER = (FormatSupportBits)1024;
const FormatSupportBits FORMAT_SUPPORT_BITS_STORAGE_BUFFER = (FormatSupportBits)2048;
const FormatSupportBits FORMAT_SUPPORT_BITS_STORAGE_BUFFER_ATOMICS = (FormatSupportBits)4096;
const FormatSupportBits FORMAT_SUPPORT_BITS_VERTEX_BUFFER = (FormatSupportBits)8192;
const FormatSupportBits FORMAT_SUPPORT_BITS_STORAGE_READ_WITHOUT_FORMAT = (FormatSupportBits)16384;
const FormatSupportBits FORMAT_SUPPORT_BITS_STORAGE_WRITE_WITHOUT_FORMAT = (FormatSupportBits)32768;
const FormatSupportBits FORMAT_SUPPORT_BITS_HOST_COPY = (FormatSupportBits)65536;
const FormatSupportBits FORMAT_SUPPORT_BITS_SPARSE = (FormatSupportBits)131072;
const FormatSupportBits FORMAT_SUPPORT_BITS_SPARSE_3D = (FormatSupportBits)262144;

typedef StageBits = uint;
const StageBits STAGE_BITS_ALL = (StageBits)0;
const StageBits STAGE_BITS_NONE = (StageBits)2147483647;
const StageBits STAGE_BITS_INDEX_INPUT = (StageBits)1;
const StageBits STAGE_BITS_VERTEX_SHADER = (StageBits)2;
const StageBits STAGE_BITS_TESS_CONTROL_SHADER = (StageBits)4;
const StageBits STAGE_BITS_TESS_EVALUATION_SHADER = (StageBits)8;
const StageBits STAGE_BITS_GEOMETRY_SHADER = (StageBits)16;
const StageBits STAGE_BITS_TASK_SHADER = (StageBits)32;
const StageBits STAGE_BITS_MESH_SHADER = (StageBits)64;
const StageBits STAGE_BITS_FRAGMENT_SHADER = (StageBits)128;
const StageBits STAGE_BITS_DEPTH_STENCIL_ATTACHMENT = (StageBits)256;
const StageBits STAGE_BITS_COLOR_ATTACHMENT = (StageBits)512;
const StageBits STAGE_BITS_SHADING_RATE_ATTACHMENT = (StageBits)1024;
const StageBits STAGE_BITS_COMPUTE_SHADER = (StageBits)2048;
const StageBits STAGE_BITS_RAYGEN_SHADER = (StageBits)4096;
const StageBits STAGE_BITS_MISS_SHADER = (StageBits)8192;
const StageBits STAGE_BITS_INTERSECTION_SHADER = (StageBits)16384;
const StageBits STAGE_BITS_CLOSEST_HIT_SHADER = (StageBits)32768;
const StageBits STAGE_BITS_ANY_HIT_SHADER = (StageBits)65536;
const StageBits STAGE_BITS_CALLABLE_SHADER = (StageBits)131072;
const StageBits STAGE_BITS_ACCELERATION_STRUCTURE = (StageBits)262144;
const StageBits STAGE_BITS_MICROMAP = (StageBits)524288;
const StageBits STAGE_BITS_RESOLVE = (StageBits)1048576;
const StageBits STAGE_BITS_RESOLVE_ATTACHMENT = (StageBits)2097152;
const StageBits STAGE_BITS_COPY = (StageBits)4194304;
const StageBits STAGE_BITS_CLEAR_STORAGE = (StageBits)8388608;
const StageBits STAGE_BITS_INDIRECT = (StageBits)16777216;
const StageBits STAGE_BITS_HOST = (StageBits)33554432;
const StageBits STAGE_BITS_VIDEO_DECODE = (StageBits)67108864;
const StageBits STAGE_BITS_VIDEO_ENCODE = (StageBits)134217728;
const StageBits STAGE_BITS_TESSELLATION_SHADERS = (StageBits)12;
const StageBits STAGE_BITS_MESH_SHADERS = (StageBits)96;
const StageBits STAGE_BITS_GRAPHICS_SHADERS = (StageBits)254;
const StageBits STAGE_BITS_RAY_TRACING_SHADERS = (StageBits)258048;
const StageBits STAGE_BITS_ALL_SHADERS = (StageBits)260350;
const StageBits STAGE_BITS_ALL_ATTACHMENT = (StageBits)1792;
const StageBits STAGE_BITS_GRAPHICS = (StageBits)2047;
const StageBits STAGE_BITS_ALL_RESOLVE = (StageBits)3145728;

typedef AccessBits = uint;
const AccessBits ACCESS_BITS_NONE = (AccessBits)0;
const AccessBits ACCESS_BITS_INDEX_BUFFER = (AccessBits)1;
const AccessBits ACCESS_BITS_VERTEX_BUFFER = (AccessBits)2;
const AccessBits ACCESS_BITS_CONSTANT_BUFFER = (AccessBits)4;
const AccessBits ACCESS_BITS_ARGUMENT_BUFFER = (AccessBits)8;
const AccessBits ACCESS_BITS_SCRATCH_BUFFER = (AccessBits)16;
const AccessBits ACCESS_BITS_COLOR_ATTACHMENT_READ = (AccessBits)32;
const AccessBits ACCESS_BITS_COLOR_ATTACHMENT_WRITE = (AccessBits)64;
const AccessBits ACCESS_BITS_DEPTH_STENCIL_ATTACHMENT_READ = (AccessBits)128;
const AccessBits ACCESS_BITS_DEPTH_STENCIL_ATTACHMENT_WRITE = (AccessBits)256;
const AccessBits ACCESS_BITS_SHADING_RATE_ATTACHMENT = (AccessBits)512;
const AccessBits ACCESS_BITS_INPUT_ATTACHMENT = (AccessBits)1024;
const AccessBits ACCESS_BITS_ACCELERATION_STRUCTURE_READ = (AccessBits)2048;
const AccessBits ACCESS_BITS_ACCELERATION_STRUCTURE_WRITE = (AccessBits)4096;
const AccessBits ACCESS_BITS_MICROMAP_READ = (AccessBits)8192;
const AccessBits ACCESS_BITS_MICROMAP_WRITE = (AccessBits)16384;
const AccessBits ACCESS_BITS_SHADER_RESOURCE = (AccessBits)32768;
const AccessBits ACCESS_BITS_SHADER_RESOURCE_STORAGE = (AccessBits)65536;
const AccessBits ACCESS_BITS_SHADER_BINDING_TABLE = (AccessBits)131072;
const AccessBits ACCESS_BITS_COPY_SOURCE = (AccessBits)262144;
const AccessBits ACCESS_BITS_COPY_DESTINATION = (AccessBits)524288;
const AccessBits ACCESS_BITS_RESOLVE_SOURCE = (AccessBits)1048576;
const AccessBits ACCESS_BITS_RESOLVE_DESTINATION = (AccessBits)2097152;
const AccessBits ACCESS_BITS_RESOLVE_ATTACHMENT_SOURCE = (AccessBits)4194304;
const AccessBits ACCESS_BITS_RESOLVE_ATTACHMENT_DESTINATION = (AccessBits)8388608;
const AccessBits ACCESS_BITS_CLEAR_STORAGE = (AccessBits)16777216;
const AccessBits ACCESS_BITS_HOST_READ = (AccessBits)33554432;
const AccessBits ACCESS_BITS_HOST_WRITE = (AccessBits)67108864;
const AccessBits ACCESS_BITS_VIDEO_DECODE_READ = (AccessBits)134217728;
const AccessBits ACCESS_BITS_VIDEO_DECODE_WRITE = (AccessBits)268435456;
const AccessBits ACCESS_BITS_VIDEO_ENCODE_READ = (AccessBits)536870912;
const AccessBits ACCESS_BITS_VIDEO_ENCODE_WRITE = (AccessBits)1073741824;
const AccessBits ACCESS_BITS_COLOR_ATTACHMENT = (AccessBits)96;
const AccessBits ACCESS_BITS_DEPTH_STENCIL_ATTACHMENT = (AccessBits)384;
const AccessBits ACCESS_BITS_ACCELERATION_STRUCTURE = (AccessBits)6144;
const AccessBits ACCESS_BITS_MICROMAP = (AccessBits)24576;
const AccessBits ACCESS_BITS_VIDEO_DECODE = (AccessBits)402653184;
const AccessBits ACCESS_BITS_VIDEO_ENCODE = (AccessBits)1610612736;

typedef Layout = char;
const Layout LAYOUT_UNDEFINED = (Layout)0;
const Layout LAYOUT_GENERAL = (Layout)1;
const Layout LAYOUT_PRESENT = (Layout)2;
const Layout LAYOUT_COLOR_ATTACHMENT = (Layout)3;
const Layout LAYOUT_DEPTH_STENCIL_ATTACHMENT = (Layout)4;
const Layout LAYOUT_DEPTH_READONLY_STENCIL_ATTACHMENT = (Layout)5;
const Layout LAYOUT_DEPTH_ATTACHMENT_STENCIL_READONLY = (Layout)6;
const Layout LAYOUT_DEPTH_STENCIL_READONLY = (Layout)7;
const Layout LAYOUT_SHADING_RATE_ATTACHMENT = (Layout)8;
const Layout LAYOUT_INPUT_ATTACHMENT = (Layout)9;
const Layout LAYOUT_SHADER_RESOURCE = (Layout)10;
const Layout LAYOUT_SHADER_RESOURCE_STORAGE = (Layout)11;
const Layout LAYOUT_COPY_SOURCE = (Layout)12;
const Layout LAYOUT_COPY_DESTINATION = (Layout)13;
const Layout LAYOUT_RESOLVE_SOURCE = (Layout)14;
const Layout LAYOUT_RESOLVE_DESTINATION = (Layout)15;
const Layout LAYOUT_VIDEO_DECODE_DST = (Layout)16;
const Layout LAYOUT_VIDEO_DECODE_DPB = (Layout)17;
const Layout LAYOUT_VIDEO_ENCODE_SRC = (Layout)18;
const Layout LAYOUT_VIDEO_ENCODE_DPB = (Layout)19;
const Layout LAYOUT_MAX_NUM = (Layout)20;

struct AccessStage
{
    AccessBits access;
    StageBits stages;
}

struct AccessLayoutStage
{
    AccessBits access;
    Layout layout;
    StageBits stages;
}

struct GlobalBarrierDesc
{
    AccessStage before;
    AccessStage after;
}

struct BufferBarrierDesc
{
    Buffer* buffer;
    AccessStage before;
    AccessStage after;
    Queue* src_queue;
    Queue* dst_queue;
}

struct TextureBarrierDesc
{
    Texture* texture;
    AccessLayoutStage before;
    AccessLayoutStage after;
    Dim mip_offset;
    Dim mip_num;
    Dim layer_offset;
    Dim layer_num;
    PlaneBits planes;
    Queue* src_queue;
    Queue* dst_queue;
}

struct BarrierDesc
{
    GlobalBarrierDesc* globals;
    uint global_num;
    BufferBarrierDesc* buffers;
    uint buffer_num;
    TextureBarrierDesc* textures;
    uint texture_num;
}

typedef TextureType = char;
const TextureType TEXTURE_TYPE_TEXTURE_1D = (TextureType)0;
const TextureType TEXTURE_TYPE_TEXTURE_2D = (TextureType)1;
const TextureType TEXTURE_TYPE_TEXTURE_3D = (TextureType)2;
const TextureType TEXTURE_TYPE_MAX_NUM = (TextureType)3;

typedef SharingMode = char;
const SharingMode SHARING_MODE_CONCURRENT = (SharingMode)0;
const SharingMode SHARING_MODE_EXCLUSIVE = (SharingMode)1;
const SharingMode SHARING_MODE_SIMULTANEOUS = (SharingMode)2;
const SharingMode SHARING_MODE_MAX_NUM = (SharingMode)3;

typedef TextureUsageBits = ushort;
const TextureUsageBits TEXTURE_USAGE_BITS_NONE = (TextureUsageBits)0;
const TextureUsageBits TEXTURE_USAGE_BITS_SHADER_RESOURCE = (TextureUsageBits)1;
const TextureUsageBits TEXTURE_USAGE_BITS_SHADER_RESOURCE_STORAGE = (TextureUsageBits)2;
const TextureUsageBits TEXTURE_USAGE_BITS_COLOR_ATTACHMENT = (TextureUsageBits)4;
const TextureUsageBits TEXTURE_USAGE_BITS_DEPTH_STENCIL_ATTACHMENT = (TextureUsageBits)8;
const TextureUsageBits TEXTURE_USAGE_BITS_SHADING_RATE_ATTACHMENT = (TextureUsageBits)16;
const TextureUsageBits TEXTURE_USAGE_BITS_INPUT_ATTACHMENT = (TextureUsageBits)32;
const TextureUsageBits TEXTURE_USAGE_BITS_HOST_TRANSFER = (TextureUsageBits)64;
const TextureUsageBits TEXTURE_USAGE_BITS_VIDEO_DECODE = (TextureUsageBits)128;
const TextureUsageBits TEXTURE_USAGE_BITS_VIDEO_ENCODE = (TextureUsageBits)256;
const TextureUsageBits TEXTURE_USAGE_BITS_VIDEO_REFERENCE_ONLY = (TextureUsageBits)512;
const TextureUsageBits TEXTURE_USAGE_BITS_VIDEO_OUTPUT_ONLY = (TextureUsageBits)1024;
const TextureUsageBits TEXTURE_USAGE_BITS_SPARSE = (TextureUsageBits)2048;

typedef BufferUsageBits = ushort;
const BufferUsageBits BUFFER_USAGE_BITS_NONE = (BufferUsageBits)0;
const BufferUsageBits BUFFER_USAGE_BITS_SHADER_RESOURCE = (BufferUsageBits)1;
const BufferUsageBits BUFFER_USAGE_BITS_SHADER_RESOURCE_STORAGE = (BufferUsageBits)2;
const BufferUsageBits BUFFER_USAGE_BITS_VERTEX = (BufferUsageBits)4;
const BufferUsageBits BUFFER_USAGE_BITS_INDEX = (BufferUsageBits)8;
const BufferUsageBits BUFFER_USAGE_BITS_CONSTANT = (BufferUsageBits)16;
const BufferUsageBits BUFFER_USAGE_BITS_ARGUMENT = (BufferUsageBits)32;
const BufferUsageBits BUFFER_USAGE_BITS_SCRATCH = (BufferUsageBits)64;
const BufferUsageBits BUFFER_USAGE_BITS_SHADER_BINDING_TABLE = (BufferUsageBits)128;
const BufferUsageBits BUFFER_USAGE_BITS_ACCELERATION_STRUCTURE_BUILD_INPUT = (BufferUsageBits)256;
const BufferUsageBits BUFFER_USAGE_BITS_MICROMAP_BUILD_INPUT = (BufferUsageBits)512;
const BufferUsageBits BUFFER_USAGE_BITS_VIDEO_DECODE = (BufferUsageBits)1024;
const BufferUsageBits BUFFER_USAGE_BITS_VIDEO_ENCODE = (BufferUsageBits)2048;
const BufferUsageBits BUFFER_USAGE_BITS_ACCELERATION_STRUCTURE_STORAGE = (BufferUsageBits)4096;
const BufferUsageBits BUFFER_USAGE_BITS_MICROMAP_STORAGE = (BufferUsageBits)8192;
const BufferUsageBits BUFFER_USAGE_BITS_SPARSE = (BufferUsageBits)16384;

typedef VideoCodec = char;
const VideoCodec VIDEO_CODEC_NONE = (VideoCodec)0;
const VideoCodec VIDEO_CODEC_H264 = (VideoCodec)1;
const VideoCodec VIDEO_CODEC_H265 = (VideoCodec)2;
const VideoCodec VIDEO_CODEC_AV1 = (VideoCodec)3;
const VideoCodec VIDEO_CODEC_MAX_NUM = (VideoCodec)4;

struct TextureDesc
{
    TextureType type;
    TextureUsageBits usage;
    Format format;
    Dim width;
    Dim height;
    Dim depth;
    Dim mip_num;
    Dim layer_num;
    Sample sample_num;
    SharingMode sharing_mode;
    VideoCodec video_codec;
    bool video_av1_film_grain;
    ClearValue optimized_clear_value;
    bool shared;
}

struct BufferDesc
{
    ulong size;
    uint structure_stride;
    BufferUsageBits usage;
    bool byte_address;
    bool shared;
}

alias MemoryType = uint;

typedef MemoryLocation = char;
const MemoryLocation MEMORY_LOCATION_DEVICE = (MemoryLocation)0;
const MemoryLocation MEMORY_LOCATION_DEVICE_UPLOAD = (MemoryLocation)1;
const MemoryLocation MEMORY_LOCATION_HOST_UPLOAD = (MemoryLocation)2;
const MemoryLocation MEMORY_LOCATION_HOST_READBACK = (MemoryLocation)3;
const MemoryLocation MEMORY_LOCATION_MAX_NUM = (MemoryLocation)4;

struct MemoryDesc
{
    ulong size;
    uint alignment;
    MemoryType type;
    bool must_be_dedicated;
}

struct AllocateMemoryDescVma
{
    bool enable;
    uint alignment;
}

struct AllocateMemoryDesc
{
    ulong size;
    MemoryType type;
    float priority;
    AllocateMemoryDescVma vma;
    bool allow_multisample_textures;
}

typedef SharedHandleType = char;
const SharedHandleType SHARED_HANDLE_TYPE_NONE = (SharedHandleType)0;
const SharedHandleType SHARED_HANDLE_TYPE_OPAQUE_WIN32 = (SharedHandleType)1;
const SharedHandleType SHARED_HANDLE_TYPE_OPAQUE_FD = (SharedHandleType)2;
const SharedHandleType SHARED_HANDLE_TYPE_D3D12_RESOURCE = (SharedHandleType)3;
const SharedHandleType SHARED_HANDLE_TYPE_D3D12_FENCE = (SharedHandleType)4;
const SharedHandleType SHARED_HANDLE_TYPE_MAX_NUM = (SharedHandleType)5;

struct SharedHandle
{
    void* handle;
    SharedHandleType type;
    ulong size;
}

typedef TextureView = char;
const TextureView TEXTURE_VIEW_TEXTURE = (TextureView)0;
const TextureView TEXTURE_VIEW_TEXTURE_ARRAY = (TextureView)1;
const TextureView TEXTURE_VIEW_TEXTURE_CUBE = (TextureView)2;
const TextureView TEXTURE_VIEW_TEXTURE_CUBE_ARRAY = (TextureView)3;
const TextureView TEXTURE_VIEW_STORAGE_TEXTURE = (TextureView)4;
const TextureView TEXTURE_VIEW_STORAGE_TEXTURE_ARRAY = (TextureView)5;
const TextureView TEXTURE_VIEW_SUBPASS_INPUT = (TextureView)6;
const TextureView TEXTURE_VIEW_COLOR_ATTACHMENT = (TextureView)7;
const TextureView TEXTURE_VIEW_DEPTH_STENCIL_ATTACHMENT = (TextureView)8;
const TextureView TEXTURE_VIEW_SHADING_RATE_ATTACHMENT = (TextureView)9;
const TextureView TEXTURE_VIEW_MAX_NUM = (TextureView)10;

typedef BufferView = char;
const BufferView BUFFER_VIEW_BUFFER = (BufferView)0;
const BufferView BUFFER_VIEW_STRUCTURED_BUFFER = (BufferView)1;
const BufferView BUFFER_VIEW_BYTE_ADDRESS_BUFFER = (BufferView)2;
const BufferView BUFFER_VIEW_STORAGE_BUFFER = (BufferView)3;
const BufferView BUFFER_VIEW_STORAGE_STRUCTURED_BUFFER = (BufferView)4;
const BufferView BUFFER_VIEW_STORAGE_BYTE_ADDRESS_BUFFER = (BufferView)5;
const BufferView BUFFER_VIEW_CONSTANT_BUFFER = (BufferView)6;
const BufferView BUFFER_VIEW_MAX_NUM = (BufferView)7;

typedef Filter = char;
const Filter FILTER_NEAREST = (Filter)0;
const Filter FILTER_LINEAR = (Filter)1;
const Filter FILTER_MAX_NUM = (Filter)2;

typedef FilterOp = char;
const FilterOp FILTER_OP_AVERAGE = (FilterOp)0;
const FilterOp FILTER_OP_MIN = (FilterOp)1;
const FilterOp FILTER_OP_MAX = (FilterOp)2;
const FilterOp FILTER_OP_MAX_NUM = (FilterOp)3;

typedef AddressMode = char;
const AddressMode ADDRESS_MODE_REPEAT = (AddressMode)0;
const AddressMode ADDRESS_MODE_MIRRORED_REPEAT = (AddressMode)1;
const AddressMode ADDRESS_MODE_CLAMP_TO_EDGE = (AddressMode)2;
const AddressMode ADDRESS_MODE_CLAMP_TO_BORDER = (AddressMode)3;
const AddressMode ADDRESS_MODE_MIRROR_CLAMP_TO_EDGE = (AddressMode)4;
const AddressMode ADDRESS_MODE_MAX_NUM = (AddressMode)5;

typedef CompareOp = char;
const CompareOp COMPARE_OP_NONE = (CompareOp)0;
const CompareOp COMPARE_OP_ALWAYS = (CompareOp)1;
const CompareOp COMPARE_OP_NEVER = (CompareOp)2;
const CompareOp COMPARE_OP_EQUAL = (CompareOp)3;
const CompareOp COMPARE_OP_NOT_EQUAL = (CompareOp)4;
const CompareOp COMPARE_OP_LESS = (CompareOp)5;
const CompareOp COMPARE_OP_LESS_EQUAL = (CompareOp)6;
const CompareOp COMPARE_OP_GREATER = (CompareOp)7;
const CompareOp COMPARE_OP_GREATER_EQUAL = (CompareOp)8;
const CompareOp COMPARE_OP_MAX_NUM = (CompareOp)9;

typedef ComponentSwizzle = char;
const ComponentSwizzle COMPONENT_SWIZZLE_IDENTITY = (ComponentSwizzle)0;
const ComponentSwizzle COMPONENT_SWIZZLE_ZERO = (ComponentSwizzle)1;
const ComponentSwizzle COMPONENT_SWIZZLE_ONE = (ComponentSwizzle)2;
const ComponentSwizzle COMPONENT_SWIZZLE_R = (ComponentSwizzle)3;
const ComponentSwizzle COMPONENT_SWIZZLE_G = (ComponentSwizzle)4;
const ComponentSwizzle COMPONENT_SWIZZLE_B = (ComponentSwizzle)5;
const ComponentSwizzle COMPONENT_SWIZZLE_A = (ComponentSwizzle)6;
const ComponentSwizzle COMPONENT_SWIZZLE_MAX_NUM = (ComponentSwizzle)7;

struct ComponentMapping
{
    ComponentSwizzle r;
    ComponentSwizzle g;
    ComponentSwizzle b;
    ComponentSwizzle a;
}

struct TextureViewDesc
{
    Texture* texture;
    TextureView type;
    Format format;
    Dim mip_offset;
    Dim mip_num;
    Dim layer_offset;
    Dim layer_num;
    Dim slice_offset;
    Dim slice_num;
    PlaneBits planes;
    ComponentMapping components;
    Layout layout;
}

struct BufferViewDesc
{
    Buffer* buffer;
    BufferView type;
    ulong offset;
    ulong size;
    Format format;
    uint structure_stride;
}

struct AddressModes
{
    AddressMode u;
    AddressMode v;
    AddressMode w;
}

struct Filters
{
    Filter min;
    Filter mag;
    Filter mip;
    FilterOp op;
}

struct SamplerDesc
{
    Filters filters;
    char anisotropy;
    float mip_bias;
    float mip_min;
    float mip_max;
    AddressModes address_modes;
    CompareOp compare_op;
    Color border_color;
    bool is_integer;
    bool unnormalized_coordinates;
}

typedef BindPoint = char;
const BindPoint BIND_POINT_INHERIT = (BindPoint)0;
const BindPoint BIND_POINT_GRAPHICS = (BindPoint)1;
const BindPoint BIND_POINT_COMPUTE = (BindPoint)2;
const BindPoint BIND_POINT_RAY_TRACING = (BindPoint)3;
const BindPoint BIND_POINT_MAX_NUM = (BindPoint)4;

typedef PipelineLayoutBits = char;
const PipelineLayoutBits PIPELINE_LAYOUT_BITS_NONE = (PipelineLayoutBits)0;
const PipelineLayoutBits PIPELINE_LAYOUT_BITS_IGNORE_GLOBAL_SPIRV_OFFSETS = (PipelineLayoutBits)1;
const PipelineLayoutBits PIPELINE_LAYOUT_BITS_ENABLE_DRAW_PARAMETERS_EMULATION = (PipelineLayoutBits)2;
const PipelineLayoutBits PIPELINE_LAYOUT_BITS_ENABLE_DRAW_INDEX_EMULATION = (PipelineLayoutBits)4;
const PipelineLayoutBits PIPELINE_LAYOUT_BITS_SAMPLER_HEAP_DIRECTLY_INDEXED = (PipelineLayoutBits)8;
const PipelineLayoutBits PIPELINE_LAYOUT_BITS_RESOURCE_HEAP_DIRECTLY_INDEXED = (PipelineLayoutBits)16;

typedef DescriptorPoolBits = char;
const DescriptorPoolBits DESCRIPTOR_POOL_BITS_NONE = (DescriptorPoolBits)0;
const DescriptorPoolBits DESCRIPTOR_POOL_BITS_ALLOW_UPDATE_AFTER_SET = (DescriptorPoolBits)1;
const DescriptorPoolBits DESCRIPTOR_POOL_BITS_COPY_SOURCE = (DescriptorPoolBits)2;

typedef DescriptorRangeBits = char;
const DescriptorRangeBits DESCRIPTOR_RANGE_BITS_NONE = (DescriptorRangeBits)0;
const DescriptorRangeBits DESCRIPTOR_RANGE_BITS_PARTIALLY_BOUND = (DescriptorRangeBits)1;
const DescriptorRangeBits DESCRIPTOR_RANGE_BITS_ARRAY = (DescriptorRangeBits)2;
const DescriptorRangeBits DESCRIPTOR_RANGE_BITS_VARIABLE_SIZED_ARRAY = (DescriptorRangeBits)4;
const DescriptorRangeBits DESCRIPTOR_RANGE_BITS_ALLOW_UPDATE_AFTER_SET = (DescriptorRangeBits)8;
const DescriptorRangeBits DESCRIPTOR_RANGE_BITS_DATA_STATIC_WHILE_SET = (DescriptorRangeBits)16;

typedef DescriptorType = char;
const DescriptorType DESCRIPTOR_TYPE_SAMPLER = (DescriptorType)0;
const DescriptorType DESCRIPTOR_TYPE_MUTABLE = (DescriptorType)1;
const DescriptorType DESCRIPTOR_TYPE_TEXTURE = (DescriptorType)2;
const DescriptorType DESCRIPTOR_TYPE_STORAGE_TEXTURE = (DescriptorType)3;
const DescriptorType DESCRIPTOR_TYPE_INPUT_ATTACHMENT = (DescriptorType)4;
const DescriptorType DESCRIPTOR_TYPE_BUFFER = (DescriptorType)5;
const DescriptorType DESCRIPTOR_TYPE_STORAGE_BUFFER = (DescriptorType)6;
const DescriptorType DESCRIPTOR_TYPE_CONSTANT_BUFFER = (DescriptorType)7;
const DescriptorType DESCRIPTOR_TYPE_STRUCTURED_BUFFER = (DescriptorType)8;
const DescriptorType DESCRIPTOR_TYPE_STORAGE_STRUCTURED_BUFFER = (DescriptorType)9;
const DescriptorType DESCRIPTOR_TYPE_ACCELERATION_STRUCTURE = (DescriptorType)10;
const DescriptorType DESCRIPTOR_TYPE_MAX_NUM = (DescriptorType)11;

struct DescriptorRangeDesc
{
    uint base_register_index;
    uint descriptor_num;
    DescriptorType descriptor_type;
    StageBits shader_stages;
    DescriptorRangeBits flags;
}

struct DescriptorSetDesc
{
    uint register_space;
    DescriptorRangeDesc* ranges;
    uint range_num;
}

struct RootConstantDesc
{
    uint register_index;
    uint size;
    StageBits shader_stages;
}

struct RootDescriptorDesc
{
    uint register_index;
    DescriptorType descriptor_type;
    StageBits shader_stages;
}

struct RootSamplerDesc
{
    uint register_index;
    SamplerDesc desc;
    StageBits shader_stages;
}

struct PipelineLayoutDesc
{
    uint root_register_space;
    RootConstantDesc* root_constants;
    uint root_constant_num;
    RootDescriptorDesc* root_descriptors;
    uint root_descriptor_num;
    RootSamplerDesc* root_samplers;
    uint root_sampler_num;
    DescriptorSetDesc* descriptor_sets;
    uint descriptor_set_num;
    StageBits shader_stages;
    PipelineLayoutBits flags;
}

struct DescriptorPoolDesc
{
    uint descriptor_set_max_num;
    uint mutable_max_num;
    uint sampler_max_num;
    uint constant_buffer_max_num;
    uint texture_max_num;
    uint storage_texture_max_num;
    uint buffer_max_num;
    uint storage_buffer_max_num;
    uint structured_buffer_max_num;
    uint storage_structured_buffer_max_num;
    uint acceleration_structure_max_num;
    uint input_attachment_max_num;
    DescriptorPoolBits flags;
}

struct UpdateDescriptorRangeDesc
{
    DescriptorSet* descriptor_set;
    uint range_index;
    uint base_descriptor;
    Descriptor** descriptors;
    uint descriptor_num;
}

struct CopyDescriptorRangeDesc
{
    DescriptorSet* dst_descriptor_set;
    uint dst_range_index;
    uint dst_base_descriptor;
    DescriptorSet* src_descriptor_set;
    uint src_range_index;
    uint src_base_descriptor;
    uint descriptor_num;
}

struct SetDescriptorSetDesc
{
    uint set_index;
    DescriptorSet* descriptor_set;
    BindPoint bind_point;
}

struct SetRootConstantsDesc
{
    uint root_constant_index;
    void* data;
    uint size;
    ulong offset;
    BindPoint bind_point;
}

struct SetRootDescriptorDesc
{
    uint root_descriptor_index;
    Descriptor* descriptor;
    ulong offset;
    BindPoint bind_point;
}

typedef IndexType = char;
const IndexType INDEX_TYPE_UINT16 = (IndexType)0;
const IndexType INDEX_TYPE_UINT32 = (IndexType)1;
const IndexType INDEX_TYPE_MAX_NUM = (IndexType)2;

typedef PrimitiveRestart = char;
const PrimitiveRestart PRIMITIVE_RESTART_DISABLED = (PrimitiveRestart)0;
const PrimitiveRestart PRIMITIVE_RESTART_INDICES_UINT16 = (PrimitiveRestart)1;
const PrimitiveRestart PRIMITIVE_RESTART_INDICES_UINT32 = (PrimitiveRestart)2;
const PrimitiveRestart PRIMITIVE_RESTART_MAX_NUM = (PrimitiveRestart)3;

typedef VertexStreamStepRate = char;
const VertexStreamStepRate VERTEX_STREAM_STEP_RATE_PER_VERTEX = (VertexStreamStepRate)0;
const VertexStreamStepRate VERTEX_STREAM_STEP_RATE_PER_INSTANCE = (VertexStreamStepRate)1;
const VertexStreamStepRate VERTEX_STREAM_STEP_RATE_MAX_NUM = (VertexStreamStepRate)2;

typedef Topology = char;
const Topology TOPOLOGY_POINT_LIST = (Topology)0;
const Topology TOPOLOGY_LINE_LIST = (Topology)1;
const Topology TOPOLOGY_LINE_STRIP = (Topology)2;
const Topology TOPOLOGY_TRIANGLE_LIST = (Topology)3;
const Topology TOPOLOGY_TRIANGLE_STRIP = (Topology)4;
const Topology TOPOLOGY_LINE_LIST_WITH_ADJACENCY = (Topology)5;
const Topology TOPOLOGY_LINE_STRIP_WITH_ADJACENCY = (Topology)6;
const Topology TOPOLOGY_TRIANGLE_LIST_WITH_ADJACENCY = (Topology)7;
const Topology TOPOLOGY_TRIANGLE_STRIP_WITH_ADJACENCY = (Topology)8;
const Topology TOPOLOGY_PATCH_LIST = (Topology)9;
const Topology TOPOLOGY_MAX_NUM = (Topology)10;

struct InputAssemblyDesc
{
    Topology topology;
    char tess_control_point_num;
    PrimitiveRestart primitive_restart;
}

struct VertexAttributeD3D
{
    ZString semantic_name;
    uint semantic_index;
}

struct VertexAttributeVK
{
    uint location;
}

struct VertexAttributeDesc
{
    VertexAttributeD3D d3d;
    VertexAttributeVK vk;
    uint offset;
    Format format;
    ushort stream_index;
}

struct VertexStreamDesc
{
    ushort binding_slot;
    VertexStreamStepRate step_rate;
    ushort stride;
    uint instance_step_rate;
}

struct VertexInputDesc
{
    VertexAttributeDesc* attributes;
    char attribute_num;
    VertexStreamDesc* streams;
    char stream_num;
}

struct VertexBufferDesc
{
    Buffer* buffer;
    ulong offset;
    uint stride;
}

typedef FillMode = char;
const FillMode FILL_MODE_SOLID = (FillMode)0;
const FillMode FILL_MODE_WIREFRAME = (FillMode)1;
const FillMode FILL_MODE_MAX_NUM = (FillMode)2;

typedef CullMode = char;
const CullMode CULL_MODE_NONE = (CullMode)0;
const CullMode CULL_MODE_FRONT = (CullMode)1;
const CullMode CULL_MODE_BACK = (CullMode)2;
const CullMode CULL_MODE_MAX_NUM = (CullMode)3;

typedef ShadingRate = char;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_1X1 = (ShadingRate)0;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_1X2 = (ShadingRate)1;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_2X1 = (ShadingRate)2;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_2X2 = (ShadingRate)3;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_2X4 = (ShadingRate)4;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_4X2 = (ShadingRate)5;
const ShadingRate SHADING_RATE_FRAGMENT_SIZE_4X4 = (ShadingRate)6;
const ShadingRate SHADING_RATE_MAX_NUM = (ShadingRate)7;

typedef ShadingRateCombiner = char;
const ShadingRateCombiner SHADING_RATE_COMBINER_KEEP = (ShadingRateCombiner)0;
const ShadingRateCombiner SHADING_RATE_COMBINER_REPLACE = (ShadingRateCombiner)1;
const ShadingRateCombiner SHADING_RATE_COMBINER_MIN = (ShadingRateCombiner)2;
const ShadingRateCombiner SHADING_RATE_COMBINER_MAX = (ShadingRateCombiner)3;
const ShadingRateCombiner SHADING_RATE_COMBINER_SUM = (ShadingRateCombiner)4;
const ShadingRateCombiner SHADING_RATE_COMBINER_MAX_NUM = (ShadingRateCombiner)5;

struct DepthBiasDesc
{
    float constant;
    float clamp;
    float slope;
}

struct RasterizationDesc
{
    DepthBiasDesc depth_bias;
    FillMode fill_mode;
    CullMode cull_mode;
    bool front_counter_clockwise;
    bool depth_clamp;
    bool line_smoothing;
    bool conservative_raster;
    bool shading_rate;
}

struct MultisampleDesc
{
    uint sample_mask;
    Sample sample_num;
    bool alpha_to_coverage;
    bool sample_locations;
}

struct ShadingRateDesc
{
    ShadingRate shading_rate;
    ShadingRateCombiner primitive_combiner;
    ShadingRateCombiner attachment_combiner;
}

typedef Multiview = char;
const Multiview MULTIVIEW_LAYER_BASED = (Multiview)0;
const Multiview MULTIVIEW_VIEWPORT_BASED = (Multiview)1;
const Multiview MULTIVIEW_FLEXIBLE = (Multiview)2;
const Multiview MULTIVIEW_MAX_NUM = (Multiview)3;

typedef LogicOp = char;
const LogicOp LOGIC_OP_NONE = (LogicOp)0;
const LogicOp LOGIC_OP_CLEAR = (LogicOp)1;
const LogicOp LOGIC_OP_AND = (LogicOp)2;
const LogicOp LOGIC_OP_AND_REVERSE = (LogicOp)3;
const LogicOp LOGIC_OP_COPY = (LogicOp)4;
const LogicOp LOGIC_OP_AND_INVERTED = (LogicOp)5;
const LogicOp LOGIC_OP_XOR = (LogicOp)6;
const LogicOp LOGIC_OP_OR = (LogicOp)7;
const LogicOp LOGIC_OP_NOR = (LogicOp)8;
const LogicOp LOGIC_OP_EQUIVALENT = (LogicOp)9;
const LogicOp LOGIC_OP_INVERT = (LogicOp)10;
const LogicOp LOGIC_OP_OR_REVERSE = (LogicOp)11;
const LogicOp LOGIC_OP_COPY_INVERTED = (LogicOp)12;
const LogicOp LOGIC_OP_OR_INVERTED = (LogicOp)13;
const LogicOp LOGIC_OP_NAND = (LogicOp)14;
const LogicOp LOGIC_OP_SET = (LogicOp)15;
const LogicOp LOGIC_OP_MAX_NUM = (LogicOp)16;

typedef StencilOp = char;
const StencilOp STENCIL_OP_KEEP = (StencilOp)0;
const StencilOp STENCIL_OP_ZERO = (StencilOp)1;
const StencilOp STENCIL_OP_REPLACE = (StencilOp)2;
const StencilOp STENCIL_OP_INCREMENT_AND_CLAMP = (StencilOp)3;
const StencilOp STENCIL_OP_DECREMENT_AND_CLAMP = (StencilOp)4;
const StencilOp STENCIL_OP_INVERT = (StencilOp)5;
const StencilOp STENCIL_OP_INCREMENT_AND_WRAP = (StencilOp)6;
const StencilOp STENCIL_OP_DECREMENT_AND_WRAP = (StencilOp)7;
const StencilOp STENCIL_OP_MAX_NUM = (StencilOp)8;

typedef BlendFactor = char;
const BlendFactor BLEND_FACTOR_ZERO = (BlendFactor)0;
const BlendFactor BLEND_FACTOR_ONE = (BlendFactor)1;
const BlendFactor BLEND_FACTOR_SRC_COLOR = (BlendFactor)2;
const BlendFactor BLEND_FACTOR_ONE_MINUS_SRC_COLOR = (BlendFactor)3;
const BlendFactor BLEND_FACTOR_DST_COLOR = (BlendFactor)4;
const BlendFactor BLEND_FACTOR_ONE_MINUS_DST_COLOR = (BlendFactor)5;
const BlendFactor BLEND_FACTOR_SRC_ALPHA = (BlendFactor)6;
const BlendFactor BLEND_FACTOR_ONE_MINUS_SRC_ALPHA = (BlendFactor)7;
const BlendFactor BLEND_FACTOR_DST_ALPHA = (BlendFactor)8;
const BlendFactor BLEND_FACTOR_ONE_MINUS_DST_ALPHA = (BlendFactor)9;
const BlendFactor BLEND_FACTOR_CONSTANT_COLOR = (BlendFactor)10;
const BlendFactor BLEND_FACTOR_ONE_MINUS_CONSTANT_COLOR = (BlendFactor)11;
const BlendFactor BLEND_FACTOR_CONSTANT_ALPHA = (BlendFactor)12;
const BlendFactor BLEND_FACTOR_ONE_MINUS_CONSTANT_ALPHA = (BlendFactor)13;
const BlendFactor BLEND_FACTOR_SRC_ALPHA_SATURATE = (BlendFactor)14;
const BlendFactor BLEND_FACTOR_SRC1_COLOR = (BlendFactor)15;
const BlendFactor BLEND_FACTOR_ONE_MINUS_SRC1_COLOR = (BlendFactor)16;
const BlendFactor BLEND_FACTOR_SRC1_ALPHA = (BlendFactor)17;
const BlendFactor BLEND_FACTOR_ONE_MINUS_SRC1_ALPHA = (BlendFactor)18;
const BlendFactor BLEND_FACTOR_MAX_NUM = (BlendFactor)19;

typedef BlendOp = char;
const BlendOp BLEND_OP_ADD = (BlendOp)0;
const BlendOp BLEND_OP_SUBTRACT = (BlendOp)1;
const BlendOp BLEND_OP_REVERSE_SUBTRACT = (BlendOp)2;
const BlendOp BLEND_OP_MIN = (BlendOp)3;
const BlendOp BLEND_OP_MAX = (BlendOp)4;
const BlendOp BLEND_OP_MAX_NUM = (BlendOp)5;

typedef ColorWriteBits = char;
const ColorWriteBits COLOR_WRITE_BITS_NONE = (ColorWriteBits)0;
const ColorWriteBits COLOR_WRITE_BITS_R = (ColorWriteBits)1;
const ColorWriteBits COLOR_WRITE_BITS_G = (ColorWriteBits)2;
const ColorWriteBits COLOR_WRITE_BITS_B = (ColorWriteBits)4;
const ColorWriteBits COLOR_WRITE_BITS_A = (ColorWriteBits)8;
const ColorWriteBits COLOR_WRITE_BITS_RGB = (ColorWriteBits)7;
const ColorWriteBits COLOR_WRITE_BITS_RGBA = (ColorWriteBits)15;

struct StencilDesc
{
    CompareOp compare_op;
    StencilOp fail_op;
    StencilOp pass_op;
    StencilOp depth_fail_op;
    char write_mask;
    char compare_mask;
}

struct DepthAttachmentDesc
{
    CompareOp compare_op;
    bool write;
    bool bounds_test;
}

struct StencilAttachmentDesc
{
    StencilDesc front;
    StencilDesc back;
}

struct BlendDesc
{
    BlendFactor src_factor;
    BlendFactor dst_factor;
    BlendOp op;
}

struct ColorAttachmentDesc
{
    Format format;
    BlendDesc color_blend;
    BlendDesc alpha_blend;
    ColorWriteBits color_write_mask;
    bool blend_enabled;
}

struct OutputMergerDesc
{
    ColorAttachmentDesc* colors;
    uint color_num;
    DepthAttachmentDesc depth;
    StencilAttachmentDesc stencil;
    Format depth_stencil_format;
    LogicOp logic_op;
    uint view_mask;
    Multiview multiview;
}

typedef Robustness = char;
const Robustness ROBUSTNESS_DEFAULT = (Robustness)0;
const Robustness ROBUSTNESS_OFF = (Robustness)1;
const Robustness ROBUSTNESS_VK = (Robustness)2;
const Robustness ROBUSTNESS_D3D12 = (Robustness)3;
const Robustness ROBUSTNESS_MAX_NUM = (Robustness)4;

typedef GraphicsPipelineBits = char;
const GraphicsPipelineBits GRAPHICS_PIPELINE_BITS_NONE = (GraphicsPipelineBits)0;
const GraphicsPipelineBits GRAPHICS_PIPELINE_BITS_FAIL_ON_CACHE_MISS = (GraphicsPipelineBits)1;

typedef ComputePipelineBits = char;
const ComputePipelineBits COMPUTE_PIPELINE_BITS_NONE = (ComputePipelineBits)0;
const ComputePipelineBits COMPUTE_PIPELINE_BITS_FAIL_ON_CACHE_MISS = (ComputePipelineBits)1;

struct PipelineCacheDesc
{
    void* data;
    ulong size;
}

struct ShaderDesc
{
    StageBits stage;
    void* bytecode;
    ulong size;
    ZString entry_point_name;
    Dim thread_group_size_x;
    Dim thread_group_size_y;
    Dim thread_group_size_z;
}

struct GraphicsPipelineDesc
{
    PipelineLayout* pipeline_layout;
    VertexInputDesc* vertex_input;
    InputAssemblyDesc input_assembly;
    RasterizationDesc rasterization;
    MultisampleDesc* multisample;
    OutputMergerDesc output_merger;
    ShaderDesc* shaders;
    uint shader_num;
    GraphicsPipelineBits flags;
    Robustness robustness;
    PipelineCache* cache;
}

struct ComputePipelineDesc
{
    PipelineLayout* pipeline_layout;
    ShaderDesc shader;
    ComputePipelineBits flags;
    Robustness robustness;
    PipelineCache* cache;
    uint wave_lane_num;
}

typedef LoadOp = char;
const LoadOp LOAD_OP_LOAD = (LoadOp)0;
const LoadOp LOAD_OP_CLEAR = (LoadOp)1;
const LoadOp LOAD_OP_MAX_NUM = (LoadOp)2;

typedef StoreOp = char;
const StoreOp STORE_OP_STORE = (StoreOp)0;
const StoreOp STORE_OP_DISCARD = (StoreOp)1;
const StoreOp STORE_OP_NONE = (StoreOp)2;
const StoreOp STORE_OP_MAX_NUM = (StoreOp)3;

typedef ResolveOp = char;
const ResolveOp RESOLVE_OP_AVERAGE = (ResolveOp)0;
const ResolveOp RESOLVE_OP_MIN = (ResolveOp)1;
const ResolveOp RESOLVE_OP_MAX = (ResolveOp)2;
const ResolveOp RESOLVE_OP_SAMPLE_ZERO = (ResolveOp)3;
const ResolveOp RESOLVE_OP_MAX_NUM = (ResolveOp)4;

typedef ResolveOpBits = char;
const ResolveOpBits RESOLVE_OP_BITS_NONE = (ResolveOpBits)0;
const ResolveOpBits RESOLVE_OP_BITS_AVERAGE = (ResolveOpBits)1;
const ResolveOpBits RESOLVE_OP_BITS_MIN = (ResolveOpBits)2;
const ResolveOpBits RESOLVE_OP_BITS_MAX = (ResolveOpBits)4;
const ResolveOpBits RESOLVE_OP_BITS_SAMPLE_ZERO = (ResolveOpBits)8;

struct ResolveOps
{
    ResolveOpBits color;
    ResolveOpBits color_integer;
    ResolveOpBits depth;
    ResolveOpBits stencil;
}

struct AttachmentDesc
{
    Descriptor* descriptor;
    ClearValue clear_value;
    LoadOp load_op;
    StoreOp store_op;
    ResolveOp resolve_op;
    Descriptor* resolve_dst;
}

struct RenderingDesc
{
    AttachmentDesc* colors;
    uint color_num;
    AttachmentDesc depth;
    AttachmentDesc stencil;
    Descriptor* shading_rate;
    uint view_mask;
}

typedef QueryType = char;
const QueryType QUERY_TYPE_TIMESTAMP = (QueryType)0;
const QueryType QUERY_TYPE_TIMESTAMP_COPY_QUEUE = (QueryType)1;
const QueryType QUERY_TYPE_OCCLUSION = (QueryType)2;
const QueryType QUERY_TYPE_PIPELINE_STATISTICS = (QueryType)3;
const QueryType QUERY_TYPE_ACCELERATION_STRUCTURE_SIZE = (QueryType)4;
const QueryType QUERY_TYPE_ACCELERATION_STRUCTURE_COMPACTED_SIZE = (QueryType)5;
const QueryType QUERY_TYPE_MICROMAP_COMPACTED_SIZE = (QueryType)6;
const QueryType QUERY_TYPE_MAX_NUM = (QueryType)7;

struct QueryPoolDesc
{
    QueryType query_type;
    uint capacity;
}

struct PipelineStatisticsDesc
{
    ulong input_vertex_num;
    ulong input_primitive_num;
    ulong vertex_shader_invocation_num;
    ulong geometry_shader_invocation_num;
    ulong geometry_shader_primitive_num;
    ulong rasterizer_in_primitive_num;
    ulong rasterizer_out_primitive_num;
    ulong fragment_shader_invocation_num;
    ulong tess_control_shader_invocation_num;
    ulong tess_evaluation_shader_invocation_num;
    ulong compute_shader_invocation_num;
    ulong task_shader_invocation_num;
    ulong mesh_shader_invocation_num;
    ulong mesh_shader_primitive_num;
}

struct DrawDesc
{
    uint vertex_num;
    uint instance_num;
    uint base_vertex;
    uint base_instance;
}

struct DrawIndexedDesc
{
    uint index_num;
    uint instance_num;
    uint base_index;
    int base_vertex;
    uint base_instance;
}

struct DispatchDesc
{
    uint work_group_num_x;
    uint work_group_num_y;
    uint work_group_num_z;
}

struct DrawBaseDesc
{
    uint shader_emulated_base_vertex;
    uint shader_emulated_base_instance;
    uint vertex_num;
    uint instance_num;
    uint base_vertex;
    uint base_instance;
}

struct DrawIndexedBaseDesc
{
    int shader_emulated_base_vertex;
    uint shader_emulated_base_instance;
    uint index_num;
    uint instance_num;
    uint base_index;
    int base_vertex;
    uint base_instance;
}

struct TextureRegionDesc
{
    Dim x;
    Dim y;
    Dim z;
    Dim width;
    Dim height;
    Dim depth;
    Dim mip_offset;
    Dim layer_offset;
    PlaneBits planes;
}

struct TextureDataLayoutDesc
{
    ulong offset;
    uint row_pitch;
    uint slice_pitch;
}

struct UploadHostMemoryToTextureDesc
{
    void* src_data;
    Texture* dst_texture;
    TextureRegionDesc dst_region;
    uint src_row_pitch;
    uint src_slice_pitch;
}

struct ReadbackTextureToHostMemoryDesc
{
    Texture* src_texture;
    void* dst_data;
    TextureRegionDesc src_region;
    uint dst_row_pitch;
    uint dst_slice_pitch;
}

struct FenceDesc
{
    ulong initial_value;
    bool shared;
}

struct FenceSubmitDesc
{
    Fence* fence;
    ulong value;
    StageBits stages;
}

struct QueueSubmitDesc
{
    FenceSubmitDesc* wait_fences;
    uint wait_fence_num;
    CommandBuffer** command_buffers;
    uint command_buffer_num;
    FenceSubmitDesc* signal_fences;
    uint signal_fence_num;
    SwapChain* swap_chain;
    ulong present_id;
}

struct ClearAttachmentDesc
{
    ClearValue value;
    PlaneBits planes;
    char color_attachment_index;
}

struct ClearStorageDesc
{
    Descriptor* descriptor;
    Color value;
    uint set_index;
    uint range_index;
    uint descriptor_index;
}

typedef Vendor = char;
const Vendor VENDOR_UNKNOWN = (Vendor)0;
const Vendor VENDOR_NVIDIA = (Vendor)1;
const Vendor VENDOR_AMD = (Vendor)2;
const Vendor VENDOR_INTEL = (Vendor)3;
const Vendor VENDOR_MAX_NUM = (Vendor)4;

typedef Architecture = char;
const Architecture ARCHITECTURE_UNKNOWN = (Architecture)0;
const Architecture ARCHITECTURE_SOFTWARE = (Architecture)1;
const Architecture ARCHITECTURE_VIRTUAL = (Architecture)2;
const Architecture ARCHITECTURE_INTEGRATED = (Architecture)3;
const Architecture ARCHITECTURE_DISCRETE = (Architecture)4;
const Architecture ARCHITECTURE_MAX_NUM = (Architecture)5;

typedef QueueType = char;
const QueueType QUEUE_TYPE_GRAPHICS = (QueueType)0;
const QueueType QUEUE_TYPE_COMPUTE = (QueueType)1;
const QueueType QUEUE_TYPE_COPY = (QueueType)2;
const QueueType QUEUE_TYPE_VIDEO_DECODE = (QueueType)3;
const QueueType QUEUE_TYPE_VIDEO_ENCODE = (QueueType)4;
const QueueType QUEUE_TYPE_MAX_NUM = (QueueType)5;

struct AdapterDesc
{
    char[256] name;
    Uid uid;
    ulong video_memory_size;
    ulong shared_system_memory_size;
    uint device_id;
    uint driver_version;
    uint[5] queue_num;
    Vendor vendor;
    Architecture architecture;
    GraphicsAPI supported_graphics_apis;
}

struct DeviceDescViewport
{
    uint max_num;
    int bounds_min;
    int bounds_max;
}

struct DeviceDescDimensions
{
    uint typed_buffer_max_dim;
    Dim attachment_max_dim;
    Dim attachment_layer_max_num;
    Dim texture_1d_max_dim;
    Dim texture_2d_max_dim;
    Dim texture_3d_max_dim;
    Dim texture_layer_max_num;
}

struct DeviceDescPrecision
{
    uint viewport_bits;
    uint sub_pixel_bits;
    uint sub_texel_bits;
    uint mipmap_bits;
}

struct DeviceDescMemory
{
    ulong device_upload_heap_size;
    ulong buffer_max_size;
    ulong allocation_max_size;
    uint allocation_max_num;
    uint sampler_allocation_max_num;
    uint constant_buffer_max_range;
    uint storage_buffer_max_range;
    uint buffer_texture_granularity;
    uint alignment_default;
    uint alignment_multisample;
}

struct DeviceDescMemoryAlignment
{
    uint upload_buffer_texture_row;
    uint upload_buffer_texture_slice;
    uint buffer_shader_resource_offset;
    uint constant_buffer_offset;
    uint scratch_buffer_offset;
    uint shader_binding_table_offset;
    uint shader_record;
    uint acceleration_structure_offset;
    uint micromap_offset;
}

struct DeviceDescPipelineLayout
{
    uint descriptor_set_max_num;
    uint root_constant_max_size;
    uint root_descriptor_max_num;
    uint root_sampler_max_num;
}

struct DeviceDescDescriptorSetUpdateAfterSet
{
    uint sampler_max_num;
    uint constant_buffer_max_num;
    uint storage_buffer_max_num;
    uint texture_max_num;
    uint storage_texture_max_num;
}

struct DeviceDescDescriptorSet
{
    uint sampler_max_num;
    uint constant_buffer_max_num;
    uint storage_buffer_max_num;
    uint texture_max_num;
    uint storage_texture_max_num;
    DeviceDescDescriptorSetUpdateAfterSet update_after_set;
}

struct DeviceDescDescriptorHeap
{
    uint resource_max_num;
    uint sampler_max_num;
    uint root_constant_max_size;
    uint root_descriptor_max_num;
    uint root_sampler_max_num;
}

struct DeviceDescShaderStageUpdateAfterSet
{
    uint descriptor_sampler_max_num;
    uint descriptor_constant_buffer_max_num;
    uint descriptor_storage_buffer_max_num;
    uint descriptor_texture_max_num;
    uint descriptor_storage_texture_max_num;
    uint resource_max_num;
}

struct DeviceDescShaderStageVertex
{
    uint attribute_max_num;
    uint stream_max_num;
    uint instance_step_rate_max;
    uint output_component_max_num;
}

struct DeviceDescShaderStageTesselationControl
{
    float generation_max_level;
    uint patch_point_max_num;
    uint per_vertex_input_component_max_num;
    uint per_vertex_output_component_max_num;
    uint per_patch_output_component_max_num;
    uint total_output_component_max_num;
}

struct DeviceDescShaderStageTesselationEvaluation
{
    uint input_component_max_num;
    uint output_component_max_num;
}

struct DeviceDescShaderStageGeometry
{
    uint invocation_max_num;
    uint input_component_max_num;
    uint output_component_max_num;
    uint output_vertex_max_num;
    uint total_output_component_max_num;
}

struct DeviceDescShaderStageFragment
{
    uint input_component_max_num;
    uint attachment_max_num;
    uint dual_source_attachment_max_num;
}

struct DeviceDescShaderStageCompute
{
    uint[3] dispatch_max_dim;
    uint work_group_invocation_max_num;
    uint[3] work_group_max_dim;
    uint shared_memory_max_size;
}

struct DeviceDescShaderStageTask
{
    uint dispatch_work_group_max_num;
    uint[3] dispatch_max_dim;
    uint work_group_invocation_max_num;
    uint[3] work_group_max_dim;
    uint shared_memory_max_size;
    uint payload_max_size;
}

struct DeviceDescShaderStageMesh
{
    uint dispatch_work_group_max_num;
    uint[3] dispatch_max_dim;
    uint work_group_invocation_max_num;
    uint[3] work_group_max_dim;
    uint shared_memory_max_size;
    uint output_vertices_max_num;
    uint output_primitive_max_num;
    uint output_component_max_num;
}

struct DeviceDescShaderStageRayTracing
{
    uint shader_group_identifier_size;
    uint shader_record_max_size;
    uint shader_binding_table_max_stride;
    uint shader_binding_table_max_hit_group_record_index;
    uint shader_binding_table_max_miss_record_index;
    uint recursion_max_depth;
}

struct DeviceDescShaderStage
{
    uint descriptor_sampler_max_num;
    uint descriptor_constant_buffer_max_num;
    uint descriptor_storage_buffer_max_num;
    uint descriptor_texture_max_num;
    uint descriptor_storage_texture_max_num;
    uint resource_max_num;
    DeviceDescShaderStageUpdateAfterSet update_after_set;
    DeviceDescShaderStageVertex vertex;
    DeviceDescShaderStageTesselationControl tesselation_control;
    DeviceDescShaderStageTesselationEvaluation tesselation_evaluation;
    DeviceDescShaderStageGeometry geometry;
    DeviceDescShaderStageFragment fragment;
    DeviceDescShaderStageCompute compute;
    DeviceDescShaderStageTask task;
    DeviceDescShaderStageMesh mesh;
    DeviceDescShaderStageRayTracing ray_tracing;
}

struct DeviceDescAccelerationStructure
{
    ulong primitive_max_num;
    ulong geometry_max_num;
    ulong instance_max_num;
    uint micromap_subdivision_max_level;
}

struct DeviceDescWave
{
    uint lane_min_num;
    uint lane_max_num;
    StageBits wave_ops_stages;
    StageBits quad_ops_stages;
    StageBits derivative_ops_stages;
}

struct DeviceDescResolve
{
    ResolveOps attachment;
    ResolveOps command;
    bool independent_depth_stencil;
    bool independent_depth_stencil_none;
}

struct DeviceDescOther
{
    ulong timestamp_frequency_hz;
    uint draw_indirect_max_num;
    float sampler_lod_bias_max;
    float sampler_anisotropy_max;
    ichar texel_gather_offset_min;
    ichar texel_offset_min;
    char texel_offset_max;
    char texel_gather_offset_max;
    char clip_distance_max_num;
    char cull_distance_max_num;
    char combined_clip_and_cull_distance_max_num;
    char view_max_num;
    char shading_rate_attachment_tile_size;
    bool timestamp_copy_queue_resolve_on_copy_queue;
}

struct DeviceDescTiers
{
    char conservative_raster;
    char sample_locations;
    char ray_tracing;
    char shader_execution_reordering;
    char shading_rate;
    char resource_binding;
    char bindless;
    char memory;
    char sparse_resources;
}

struct DeviceDescFeatures
{
    bool swap_chain;
    bool present_from_compute;
    bool waitable_swap_chain;
    bool resizable_swap_chain;
    bool latest_ready_swap_chain;
    bool present_timing;
    bool flexible_multiview;
    bool layer_based_multiview;
    bool viewport_based_multiview;
    bool shared_resources;
    bool shared_fences;
    bool sparse_binding_on_compute;
    bool sparse_binding_on_copy;
    bool texture_compression_bc;
    bool texture_compression_etc2;
    bool texture_compression_astc;
    bool shader_bytecode_dxbc;
    bool shader_bytecode_dxil;
    bool shader_bytecode_spirv;
    bool shader_bytecode_wgsl;
    bool shader_bytecode_metallib;
    bool occlusion;
    bool timestamp;
    bool timestamp_copy_queue;
    bool calibrated_timestamps;
    bool additional_shading_rates;
    bool sum_shading_rate_combiner;
    bool rect_color_clears;
    bool rect_depth_stencil_clears;
    bool region_resolve;
    bool pipeline_cache;
    bool pipeline_cache_control;
    bool get_memory_desc2;
    bool enhanced_barriers;
    bool tessellation_shader;
    bool geometry_shader;
    bool mesh_shader;
    bool low_latency;
    bool loader;
    bool descriptor_heap;
    bool video;
    bool component_swizzle;
    bool independent_front_and_back_stencil_reference_and_masks;
    bool filter_op_min_max;
    bool constant_alpha_blend_factors;
    bool logic_op;
    bool depth_bounds_test;
    bool draw_indirect_count;
    bool line_smoothing;
    bool mesh_shader_pipeline_stats;
    bool dynamic_depth_bias;
    bool viewport_origin_bottom_left;
    bool pipeline_statistics;
    bool root_constants_offset;
    bool non_constant_buffer_root_descriptor_offset;
    bool mutable_descriptor_type;
    bool extended_dynamic_state;
    bool unified_texture_layouts;
    bool resource_aliasing;
    bool wave_lane_num_control;
    bool instance_step_rate;
}

struct DeviceDescShaderFeatures
{
    bool native_i8;
    bool native_i16;
    bool native_f16;
    bool native_i64;
    bool native_f64;
    bool atomics_i16;
    bool atomics_f16;
    bool atomics_f32;
    bool atomics_i64;
    bool atomics_f64;
    bool storage_read_without_format;
    bool storage_write_without_format;
    bool wave_query;
    bool wave_vote;
    bool wave_shuffle;
    bool wave_arithmetic;
    bool wave_reduction;
    bool wave_quad;
    bool viewport_index;
    bool layer_index;
    bool unnormalized_coordinates;
    bool clock;
    bool rasterized_ordered_view;
    bool barycentric;
    bool ray_tracing_position_fetch;
    bool integer_dot_product;
    bool input_attachments;
    bool draw_parameters;
    bool draw_index;
}

struct DeviceDescVideoFeaturesDecode
{
    bool h264;
    bool h265;
    bool av1;
}

struct DeviceDescVideoFeaturesEncode
{
    bool h264;
    bool h265;
    bool av1;
}

struct DeviceDescVideoFeatures
{
    DeviceDescVideoFeaturesDecode decode;
    DeviceDescVideoFeaturesEncode encode;
}

struct DeviceDesc
{
    AdapterDesc adapter_desc;
    GraphicsAPI graphics_api;
    ushort nri_version;
    ushort shader_model;
    DeviceDescViewport viewport;
    DeviceDescDimensions dimensions;
    DeviceDescPrecision precision;
    DeviceDescMemory memory;
    DeviceDescMemoryAlignment memory_alignment;
    DeviceDescPipelineLayout pipeline_layout;
    DeviceDescDescriptorSet descriptor_set;
    DeviceDescDescriptorHeap descriptor_heap;
    DeviceDescShaderStage shader_stage;
    DeviceDescAccelerationStructure acceleration_structure;
    DeviceDescWave wave;
    DeviceDescResolve resolve;
    DeviceDescOther other;
    DeviceDescTiers tiers;
    DeviceDescFeatures features;
    DeviceDescShaderFeatures shader_features;
    DeviceDescVideoFeatures video_features;
}
