"""Build the Windows x64 C3 triangle with D3D11, D3D12 and Vulkan."""

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys


HERE = Path(__file__).resolve().parent
PACKAGE = HERE.parents[1]
BUILD = HERE / "build"


def find_tool(name):
    # Prefer the Vulkan SDK's DXC over Windows SDK versions without SPIR-V.
    if name == "dxc" and "VULKAN_SDK" in os.environ:
        dxc = Path(os.environ["VULKAN_SDK"]) / "Bin/dxc.exe"
        if dxc.is_file():
            return dxc
    if path := shutil.which(name):
        return Path(path)
    programs = Path(os.environ["ProgramFiles(x86)"])
    if name == "cmake":
        vswhere = programs / "Microsoft Visual Studio/Installer/vswhere.exe"
        if vswhere.exists():
            paths = subprocess.check_output([
                vswhere, "-latest", "-products", "*", "-find",
                r"Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe",
            ], text=True).splitlines()
            if paths:
                return Path(paths[0])
    if name == "fxc":
        sdk = programs / "Windows Kits/10/bin"
        candidates = sorted(sdk.glob("10.*/x64/fxc.exe"))
        if candidates:
            return candidates[-1]
    raise SystemExit(f"Could not locate {name}. Add it to PATH and retry.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--nri", type=Path, default=PACKAGE.parent / "NRI", help="NRI source checkout")
    parser.add_argument("--api", type=str.lower, choices=("d3d11", "d3d12", "vulkan", "vk"),
                        help="Graphics API for --run or --verify (default: d3d11)")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--run", action="store_true", help="Open the triangle window after building")
    mode.add_argument("--verify", action="store_true", help="Present four frames, check GPU pixels and exit")
    args = parser.parse_args()
    if sys.platform != "win32":
        parser.error("This example uses Win32 and requires Windows.")
    if args.api and not (args.run or args.verify):
        parser.error("--api requires --run or --verify. A normal build includes all three backends.")
    if not (args.nri / "Include/NRI.h").is_file():
        parser.error("Point --nri at an NRI source checkout.")

    cmake = find_tool("cmake")
    fxc = find_tool("fxc")
    dxc = find_tool("dxc")
    c3c = find_tool("c3c")
    BUILD.mkdir(exist_ok=True)
    native = BUILD / "native"
    subprocess.run([
        cmake, "-S", args.nri.resolve(), "-B", native, "-DCMAKE_BUILD_TYPE=Release",
        f"-DCMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE={BUILD.as_posix()}",
        f"-DCMAKE_ARCHIVE_OUTPUT_DIRECTORY_RELEASE={BUILD.as_posix()}",
        "-DNRI_STATIC_LIBRARY=OFF", "-DNRI_ENABLE_D3D11_SUPPORT=ON",
        "-DNRI_ENABLE_VALIDATION_SUPPORT=ON", "-DNRI_ENABLE_NONE_SUPPORT=OFF",
        "-DNRI_ENABLE_D3D12_SUPPORT=ON", "-DNRI_ENABLE_AGILITY_SDK_SUPPORT=ON",
        "-DNRI_ENABLE_VK_SUPPORT=ON",
        "-DNRI_ENABLE_WGPU_SUPPORT=OFF", "-DNRI_ENABLE_NVTX_SUPPORT=OFF",
        "-DNRI_ENABLE_NVAPI=OFF", "-DNRI_ENABLE_AMDAGS=OFF",
    ], check=True)
    subprocess.run([cmake, "--build", native, "--config", "Release", "--target", "NRI"], check=True)

    for stage in ("vs", "ps"):
        for compiler, model, suffix, flags in (
            (fxc, "5_0", "dxbc", []),
            (dxc, "6_0", "dxil", []),
            (dxc, "6_0", "spv", ["-spirv", "-fspv-target-env=vulkan1.2"]),
        ):
            subprocess.run([compiler, "-nologo", "-T", f"{stage}_{model}", "-E", f"{stage}_main",
                            *flags, "-Fo", BUILD / f"triangle.{stage}.{suffix}", HERE / "triangle.hlsl"],
                           check=True)
    subprocess.run([c3c, "compile", HERE / "triangle.c3", "--trust=include",
                    "--libdir", PACKAGE.parent, "--lib", "nri", "-L", BUILD,
                    "-o", "triangle"], cwd=BUILD, check=True)
    exe = BUILD / "triangle.exe"
    print(f"Built {exe}", flush=True)
    if args.run or args.verify:
        command = [exe, "--api", args.api or "d3d11"]
        if args.verify:
            command.append("--verify")
        subprocess.run(command, cwd=BUILD, check=True, timeout=30 if args.verify else None)


if __name__ == "__main__":
    main()
