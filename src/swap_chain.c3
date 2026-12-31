// Generated from NRI v193 by generate.py. Do not edit.
// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.

module nri;

const ulong SWAPCHAIN_SEMAPHORE = (ulong)18446744073709551615;

typedef SwapChainFormat = char;
const SwapChainFormat SWAP_CHAIN_FORMAT_BT709_G10_16BIT = (SwapChainFormat)0;
const SwapChainFormat SWAP_CHAIN_FORMAT_BT709_G22_8BIT = (SwapChainFormat)1;
const SwapChainFormat SWAP_CHAIN_FORMAT_BT709_G22_10BIT = (SwapChainFormat)2;
const SwapChainFormat SWAP_CHAIN_FORMAT_BT2020_G2084_10BIT = (SwapChainFormat)3;
const SwapChainFormat SWAP_CHAIN_FORMAT_MAX_NUM = (SwapChainFormat)4;

typedef Scaling = char;
const Scaling SCALING_ONE_TO_ONE = (Scaling)0;
const Scaling SCALING_STRETCH = (Scaling)1;
const Scaling SCALING_MAX_NUM = (Scaling)2;

typedef Gravity = char;
const Gravity GRAVITY_MIN = (Gravity)0;
const Gravity GRAVITY_MAX = (Gravity)1;
const Gravity GRAVITY_CENTERED = (Gravity)2;
const Gravity GRAVITY_MAX_NUM = (Gravity)3;

typedef SwapChainBits = char;
const SwapChainBits SWAP_CHAIN_BITS_NONE = (SwapChainBits)0;
const SwapChainBits SWAP_CHAIN_BITS_VSYNC = (SwapChainBits)1;
const SwapChainBits SWAP_CHAIN_BITS_WAITABLE = (SwapChainBits)2;
const SwapChainBits SWAP_CHAIN_BITS_ALLOW_TEARING = (SwapChainBits)4;
const SwapChainBits SWAP_CHAIN_BITS_ALLOW_LOW_LATENCY = (SwapChainBits)8;
const SwapChainBits SWAP_CHAIN_BITS_LATEST_READY = (SwapChainBits)16;
const SwapChainBits SWAP_CHAIN_BITS_PRESENT_TIMING = (SwapChainBits)32;

struct WindowsWindow
{
    void* hwnd;
}

struct X11Window
{
    void* dpy;
    ulong window;
}

struct WaylandWindow
{
    void* display;
    void* surface;
}

struct MetalWindow
{
    void* ca_metal_layer;
}

struct AndroidWindow
{
    void* native_window;
}

struct Window
{
    WindowsWindow windows;
    X11Window x11;
    WaylandWindow wayland;
    MetalWindow metal;
    AndroidWindow android;
}

struct ChromaticityCoords
{
    float x;
    float y;
}

struct HdrMetadata
{
    ChromaticityCoords red_primary;
    ChromaticityCoords green_primary;
    ChromaticityCoords blue_primary;
    ChromaticityCoords white_point;
    float min_luminance;
    float max_luminance;
    float max_content_light_level;
    float max_frame_average_light_level;
}

struct SwapChainDesc
{
    Window window;
    Queue* queue;
    Dim width;
    Dim height;
    char texture_num;
    SwapChainFormat format;
    SwapChainBits flags;
    char queued_frame_num;
    Scaling scaling;
    Gravity gravity_x;
    Gravity gravity_y;
    HdrMetadata* hdr_metadata;
}

struct DisplayDesc
{
    ChromaticityCoords red_primary;
    ChromaticityCoords green_primary;
    ChromaticityCoords blue_primary;
    ChromaticityCoords white_point;
    float min_luminance;
    float max_luminance;
    float max_full_frame_luminance;
    float sdr_luminance;
    bool is_hdr;
}

typedef VariableRefreshSupport = char;
const VariableRefreshSupport VARIABLE_REFRESH_SUPPORT_UNKNOWN = (VariableRefreshSupport)0;
const VariableRefreshSupport VARIABLE_REFRESH_SUPPORT_UNSUPPORTED = (VariableRefreshSupport)1;
const VariableRefreshSupport VARIABLE_REFRESH_SUPPORT_SUPPORTED = (VariableRefreshSupport)2;
const VariableRefreshSupport VARIABLE_REFRESH_SUPPORT_MAX_NUM = (VariableRefreshSupport)3;

typedef DisplayRefreshMode = char;
const DisplayRefreshMode DISPLAY_REFRESH_MODE_UNKNOWN = (DisplayRefreshMode)0;
const DisplayRefreshMode DISPLAY_REFRESH_MODE_FIXED = (DisplayRefreshMode)1;
const DisplayRefreshMode DISPLAY_REFRESH_MODE_VARIABLE = (DisplayRefreshMode)2;
const DisplayRefreshMode DISPLAY_REFRESH_MODE_MAX_NUM = (DisplayRefreshMode)3;

struct DisplayRefreshInfo
{
    float min_refresh_rate;
    float max_refresh_rate;
    float nominal_refresh_rate;
    VariableRefreshSupport variable_refresh_support;
    DisplayRefreshMode refresh_mode;
}

struct PresentTiming
{
    ulong present_id;
    ulong display_time;
    ulong refresh_duration;
    bool is_variable_refresh;
}

alias CreateSwapChainFn = fn Result(Device* device, SwapChainDesc* swap_chain_desc, SwapChain** swap_chain);
alias DestroySwapChainFn = fn void(SwapChain* swap_chain);
alias GetSwapChainTexturesFn = fn Texture**(SwapChain* swap_chain, uint* texture_num);
alias GetDisplayDescFn = fn Result(SwapChain* swap_chain, DisplayDesc* display_desc);
alias AcquireNextTextureFn = fn Result(SwapChain* swap_chain, Fence* acquire_semaphore, uint* texture_index);
alias WaitForPresentFn = fn Result(SwapChain* swap_chain, ulong present_id);
alias QueuePresentFn = fn Result(SwapChain* swap_chain, Fence* release_semaphore, ulong present_id);
alias GetSwapChainNativeObjectFn = fn ulong(SwapChain* swap_chain);
alias GetPresentTimingsFn = fn Result(SwapChain* swap_chain, PresentTiming* present_timings, uint* present_timing_num);
alias GetDisplayRefreshInfoFn = fn Result(SwapChain* swap_chain, DisplayRefreshInfo* display_refresh_info);

struct SwapChainInterface
{
    CreateSwapChainFn create_swap_chain;
    DestroySwapChainFn destroy_swap_chain;
    GetSwapChainTexturesFn get_swap_chain_textures;
    GetDisplayDescFn get_display_desc;
    AcquireNextTextureFn acquire_next_texture;
    WaitForPresentFn wait_for_present;
    QueuePresentFn queue_present;
    GetSwapChainNativeObjectFn get_swap_chain_native_object;
    GetPresentTimingsFn get_present_timings;
    GetDisplayRefreshInfoFn get_display_refresh_info;
}
