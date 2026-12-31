"""Check generated declarations, build a NONE-only NRI library and run the C3 test."""

import argparse
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory


ROOT = Path(__file__).resolve().parents[1]


def build_none(nri, work):
    build = work / "native"
    options = [
        "-DCMAKE_BUILD_TYPE=Release",
        "-DNRI_STATIC_LIBRARY=OFF",
        "-DNRI_ENABLE_NONE_SUPPORT=ON",
        "-DNRI_ENABLE_LOADER_EXTENSION=ON",
        "-DNRI_ENABLE_VALIDATION_SUPPORT=OFF",
        "-DNRI_ENABLE_NVTX_SUPPORT=OFF",
    ]
    for backend in ("D3D11", "D3D12", "VK", "METAL", "WGPU"):
        options.append(f"-DNRI_ENABLE_{backend}_SUPPORT=OFF")
    for kind in ("RUNTIME", "LIBRARY", "ARCHIVE"):
        options.append(f"-DCMAKE_{kind}_OUTPUT_DIRECTORY_RELEASE={work.as_posix()}")
    subprocess.run(["cmake", "-S", nri, "-B", build, *options], check=True)
    subprocess.run(["cmake", "--build", build, "--config", "Release", "--target", "NRI"], check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("nri", type=Path, help="Path to an NRI checkout")
    args = parser.parse_args()
    nri = args.nri.resolve()
    with TemporaryDirectory(prefix="nri-c3-") as tmp:
        work = Path(tmp)
        abi = work / "abi.c3"
        subprocess.run([sys.executable, ROOT / "generate.py", nri, "--check", "--abi", abi], check=True)
        package = ["--libdir", ROOT.parent, "--lib", "nri"]
        subprocess.run(["c3c", "compile-only", "-C", abi, *package], cwd=work, check=True)
        print(f"Passed {abi.read_text().count('$assert')} C3 ABI assertions", flush=True)

        build_none(nri, work)
        sources = [ROOT / "tests" / name for name in ("smoke.c3", "extensions.c3", "ray_tracing.c3")]
        subprocess.run(["c3c", "compile", *sources, *package, "-L", work, "-o", "smoke"], check=True, cwd=work)
        env = os.environ.copy()
        if sys.platform != "win32":
            key = "DYLD_LIBRARY_PATH" if sys.platform == "darwin" else "LD_LIBRARY_PATH"
            env[key] = os.pathsep.join(filter(None, (tmp, env.get(key))))
        exe = "smoke.exe" if sys.platform == "win32" else "smoke"
        subprocess.run([work / exe], check=True, cwd=work, env=env)


if __name__ == "__main__":
    main()
