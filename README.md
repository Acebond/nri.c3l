# nri.c3l

C3 bindings for [NVIDIA Rendering Interface](https://github.com/NVIDIA-RTX/NRI) (NRI). The package calls the native C exports and the device's function table directly. Object lifetimes, synchronization and memory management follow NRI.

Generated from [NRI v193, revision `616b90dd`](https://github.com/NVIDIA-RTX/NRI/tree/616b90ddba7f37cd60cf8125bddd7a02434552fa/Include). Use a native library built from matching headers. NRI checks the exact table size, and changes to descriptor layouts can be incompatible even when the table size stays the same.

| Header | Coverage |
| --- | --- |
| [NRIDescs.h](src/descs.c3) | Handles, descriptors, unions, enums, flags and constants |
| [NRI.h](src/nri.c3) | All 112 core function pointers, interface lookup and annotations |
| [NRIDeviceCreation.h](src/device_creation.c3) | Adapter enumeration, callbacks, device creation, diagnostics and destruction |

Other extensions, including swap chains and native backend wrappers, are outside this release. The bindings require a 64-bit target. Tested on Windows x64 with C3 0.8.7 and the NONE backend.

## Use in a C3 application

Clone the package into your project's library directory. The generated sources are included. Python and libclang are only needed for regeneration and tests.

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
- `nri::get_core_interface` supplies the name and size for `nri::get_interface`. Keep the table with its device.
- C++ default arguments are explicit in C3. Use `nri::GRAPHICS_API_ALL` to enumerate all backends. For the C heap shorthand macros used by `create_placed_buffer` and `create_placed_texture`, pass `null` for memory and an offset of 0 (device), 1 (device upload), 2 (host upload) or 3 (host readback).

## Regenerate and test

Use Python 3.10+, Clang, CMake, a C++17 toolchain and `c3c` on PATH. From this repository, with the matching NRI checkout in `../NRI`, run the following in a Python virtual environment.

```sh
python -m pip install -r requirements.txt
python tests/run.py ../NRI
```

The [test runner](tests/run.py) checks for stale generated sources, compares C3 sizes, alignments, member offsets and enum values with libclang, builds a temporary NONE-only NRI library and runs the [smoke test](tests/smoke.c3). It exercises automatic and explicit adapter selection, device and buffer lifetimes, queue access and a deliberate unknown-interface error to check both callbacks. NRI bypasses its validation layer on NONE.

After updating NRI, regenerate the declarations, review the diff and run the tests again.

```sh
python generate.py ../NRI
python tests/run.py ../NRI
```

To check the generated files without compiling NRI, use `python generate.py ../NRI --check`. Edit [generate.py](generate.py) for translation changes and [helpers.c3](src/helpers.c3) for handwritten helpers.

## License

[MIT](LICENSE). The generated declarations include material from NRI under [NVIDIA's license](LICENSE-NRI.txt).
