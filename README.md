# nri.c3l

C3 bindings for [NVIDIA Rendering Interface](https://github.com/NVIDIA-RTX/NRI) (NRI). The package calls the native C exports and the device's function table directly. Object lifetimes, synchronization and memory management follow NRI.

Generated from [NRI v193, revision `616b90dd`](https://github.com/NVIDIA-RTX/NRI/tree/616b90ddba7f37cd60cf8125bddd7a02434552fa/Include). Use a native library built from matching headers. NRI checks the exact table size, and changes to descriptor layouts can be incompatible even when the table size stays the same.

| Header | Coverage |
| --- | --- |
| [NRIDescs.h](src/descs.c3) | Handles, descriptors, unions, enums, flags and constants |
| [NRI.h](src/nri.c3) | All 112 core function pointers, interface lookup and annotations |
| [NRIDeviceCreation.h](src/device_creation.c3) | Adapter enumeration, callbacks, device creation, diagnostics and destruction |
| [NRIHelper.h](src/helper.c3) | Uploads, video memory queries, format conversions and pipeline layout utilities |
| [NRISwapChain.h](src/swap_chain.c3) | Native window descriptors, swap chains, presentation, HDR metadata, display queries and timings |
| [NRIDescriptorHeap.h](src/descriptor_heap.c3) | Descriptor heap creation, resource and sampler writes, and command buffer binding |
| [NRIStreamer.h](src/streamer.c3) | Constant and host data streaming, buffer and texture uploads, and copy batches |
| [NRILoader.h](src/loader.c3) | File and memory requests, decompression, batch status, cancellation and texture data layouts |
| [NRISparse.h](src/sparse.c3) | Sparse buffers and textures, tile requirements and queue memory bindings |
| [NRIMeshShader.h](src/mesh_shader.c3) | Direct and indirect mesh task draws |
| [NRIRayTracing.h](src/ray_tracing.c3) | Ray tracing pipelines, shader binding tables, acceleration structures, opacity micromaps and ray dispatch |

The bindings require a 64-bit target. Tested on Windows x64 with C3 0.8.7, NONE, D3D11, D3D12 and Vulkan.

## Run the triangle

The [C3 triangle](examples/triangle/triangle.c3) runs on **D3D11, D3D12 and Vulkan** from one executable. It opens a fixed 960 × 640 window with `std::gfx`, uploads vertices with `HelperInterface` and presents through `SwapChainInterface` with NRI validation, vsync and one frame in flight. Press Escape or close the window to exit.

![C3 triangle rendered with NRI on D3D11](examples/triangle/triangle.png)

On Windows x64, install C3, Python 3.10+, Visual Studio with C++ and CMake tools, the Windows SDK with `fxc.exe` and the Vulkan SDK with SPIR-V capable `dxc.exe`. Put the matching NRI source checkout in `../NRI` or supply `--nri PATH`. The first build downloads NRI's pinned Vulkan headers, memory allocators and D3D12 Agility SDK.

Build once from the repository root, then select the API at launch.

```powershell
python examples/triangle/build.py
cd examples/triangle/build
./triangle.exe --api vulkan
./triangle.exe --api d3d12
./triangle.exe --api d3d11
```

D3D11 is the default. API names are case-insensitive and `vk` is an alias for `vulkan`. Use `--help` for usage. Append `--verify` to read back four frames, check the background and three interpolated colors in each, and exit automatically.

The [build script](examples/triangle/build.py) also accepts `--api` with `--run` or `--verify`. For example, from the repository root

```powershell
python examples/triangle/build.py --run --api vulkan
python examples/triangle/build.py --verify --api d3d12
```

The build embeds DXBC, DXIL and SPIR-V compiled from the same [HLSL source](examples/triangle/triangle.hlsl). Keep `NRI.dll` and the `AgilitySDK` directory alongside `triangle.exe`. Running Vulkan requires a Vulkan-capable graphics driver.

## Use in a C3 application

Clone the package into your project's library directory. The generated sources are included. Applications can use the package without Python or libclang.

```sh
git clone https://github.com/Acebond/nri.c3l.git lib/nri.c3l
```

Build or obtain the matching NRI shared library. On Windows, put `NRI.lib` in a linker search directory and `NRI.dll` next to the executable. The package links `NRI` via `@link`. For a C3 project, add `"nri"` to `dependencies`, `"lib"` to `dependency-search-paths`, and the import library directory to `linker-search-paths`.

Save this example as `main.c3`. It uses the NONE backend, which needs no GPU. For Vulkan or D3D12, select `nri::GRAPHICS_API_VK` or `nri::GRAPHICS_API_D3D12` and use an NRI build with that backend enabled.

```c3
module example;

import nri;
import std::io;

fn int main()
{
    nri::DeviceCreationDesc desc = { .graphics_api = nri::GRAPHICS_API_NONE };
    nri::Device* device;
    if (nri::create_device(&desc, &device) != nri::SUCCESS) return 1;
    defer nri::destroy_device(device);

    nri::CoreInterface api;
    if (nri::get_core_interface(device, &api) != nri::SUCCESS) return 1;

    nri::DeviceDesc* info = api.get_device_desc(device);
    io::printfn("NRI v%d, max viewports %d", info.nri_version, info.viewport.max_num);
    return 0;
}
```

With the native library in `native/`, run these commands in PowerShell from the application directory.

```powershell
c3c compile main.c3 --libdir lib --lib nri -L native -o example
Copy-Item native/NRI.dll .
./example.exe
```

## Mapping the C API

- Import `nri`. Drop the `Nri` prefix from types and use snake_case for functions and fields. For example, `NriDeviceCreationDesc.graphicsAPI` becomes `nri::DeviceCreationDesc.graphics_api`.
- Pass handles as typed pointers. Pass the address of the pointer for output handles. Treat pointers returned by descriptor getters as borrowed, read-only NRI data.
- Use typed constants such as `nri::SUCCESS`, `nri::QUEUE_TYPE_GRAPHICS` and `nri::BUFFER_USAGE_BITS_VERTEX`. Flags of the same type combine with `|`. Only zero means success.
- The [typed interface helpers](src/helpers.c3) supply the name and size for `nri::get_interface`. For example, pass a device and the address of a `nri::StreamerInterface` to `nri::get_streamer_interface`. Check the result before using the table and keep it with its device.
- Check `DeviceDesc.features.descriptor_heap`, `DeviceDesc.features.loader` and `DeviceDesc.tiers.sparse_resources` for device support. To use `LoaderInterface`, configure native NRI with `-DNRI_ENABLE_LOADER_EXTENSION=ON` (off by default). The standalone `nri::get_loader_texture_data_layout` function is available in either build.
- Check `DeviceDesc.features.mesh_shader` before calling `nri::get_mesh_shader_interface`. For `nri::get_ray_tracing_interface`, check `DeviceDesc.tiers.ray_tracing`. Tier 1 supports acceleration structures and ray tracing pipelines, tier 2 adds ray queries and indirect dispatch, and tier 3 adds opacity micromaps.
- Access `BottomLevelGeometryDesc.triangles` or `.aabbs` directly. Use `nri::HAS_BUFFER` only to indicate buffer presence during acceleration structure creation. Supply real buffers for build commands. The four packed fields of `TopLevelInstance` are accessible by name, including `instance_id` and `flags`.
- C++ default arguments are explicit in C3. Use `nri::GRAPHICS_API_ALL` to enumerate all backends. For the C heap shorthand macros used by `create_placed_buffer` and `create_placed_texture`, pass `null` for memory and an offset of 0 (device), 1 (device upload), 2 (host upload) or 3 (host readback).

## Regenerate and test

Use Python 3.10+, Clang, CMake, C and C++17 compilers and `c3c` on PATH. The NONE test build enables Loader, so CMake needs network access to fetch dependencies including ShaderMake and GDeflate on the first build. From this repository, with the matching NRI checkout in `../NRI`, run the following in a Python virtual environment.

```sh
python -m pip install -r requirements.txt
python tests/run.py ../NRI
```

The [test runner](tests/run.py) checks for stale generated sources, compares C3 sizes, alignments, member offsets and enum values with libclang, builds a temporary NONE-only NRI library and runs the [smoke test](tests/smoke.c3). It exercises adapter selection, device and buffer lifetimes, queue access, helper functions, windowless swap chain acquisition and presentation, and a deliberate unknown-interface error to check both callbacks.

The [extension tests](tests/extensions.c3) and [ray tracing tests](tests/ray_tracing.c3) call all 66 functions across DescriptorHeap, Streamer, Loader, Sparse, MeshShader and RayTracing. NONE uses stub implementations and bypasses validation, so these tests check dispatch and return values without performing file I/O, decompression or GPU work. Separate checks verify the packed words of `TopLevelInstance` and the Loader's row pitches, mip offsets and total byte size. The triangle's `--verify` mode tests rendering on a Windows desktop.

After updating NRI, regenerate the declarations, review the diff and run the tests again.

```sh
python generate.py ../NRI
python tests/run.py ../NRI
```

To check the generated files without compiling NRI, use `python generate.py ../NRI --check`. Edit [generate.py](generate.py) for translation changes and [helpers.c3](src/helpers.c3) for handwritten helpers.

## License

[MIT](LICENSE). The generated declarations include material from NRI under [NVIDIA's license](LICENSE-NRI.txt).
