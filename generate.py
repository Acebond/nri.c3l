"""Generate C3 declarations and optional ABI tests from the public NRI C headers."""

import argparse
from pathlib import Path
import re
import shutil
import subprocess

from clang.cindex import CursorKind as K, Diagnostic, Index, TranslationUnit, TypeKind as T


ROOT = Path(__file__).resolve().parent
HEADERS = {
    "NRIDescs.h": "descs.c3",
    "NRI.h": "nri.c3",
    "NRIDeviceCreation.h": "device_creation.c3",
    "NRIHelper.h": "helper.c3",
    "NRISwapChain.h": "swap_chain.c3",
    "NRIDescriptorHeap.h": "descriptor_heap.c3",
    "NRIStreamer.h": "streamer.c3",
    "NRILoader.h": "loader.c3",
    "NRISparse.h": "sparse.c3",
    "NRIMeshShader.h": "mesh_shader.c3",
    "NRIRayTracing.h": "ray_tracing.c3",
}
SOURCE = '#include "NRI.h"\n' + "".join(
    f'#include "Extensions/{name}"\n' for name in HEADERS if name not in ("NRI.h", "NRIDescs.h")
)
PRIMITIVES = {
    "void": "void", "_Bool": "bool", "bool": "bool", "char": "char",
    "int8_t": "ichar", "uint8_t": "char", "int16_t": "short", "uint16_t": "ushort",
    "int32_t": "int", "uint32_t": "uint", "int64_t": "long", "uint64_t": "ulong",
    "size_t": "usz", "float": "float", "double": "double",
}


def snake(name):
    name = name.replace("APIs", "Apis").replace("D3D", "D3d")
    name = re.sub(r"([a-z])([123])D", r"\1_\2d", name)
    name = re.sub(r"([A-Z]+)([A-Z][a-z])", r"\1_\2", name)
    name = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", name)
    return name.lower()


def type_name(name):
    if not name.startswith("Nri"):
        raise ValueError(f"Unexpected NRI type {name}")
    return name[3:].removesuffix("_t")


def c3_type(t):
    if t.kind == T.POINTER:
        elem = t.get_pointee()
        if elem.spelling == "const char":
            return "ZString"
        return c3_type(elem) + "*"
    if t.kind == T.CONSTANTARRAY:
        return f"{c3_type(t.element_type)}[{t.element_count}]"
    name = t.spelling.removeprefix("const ").removesuffix(" const")
    if name in PRIMITIVES:
        return PRIMITIVES[name]
    return type_name(name)


def signature(cursor, proto, name=""):
    if proto.kind != T.FUNCTIONPROTO or proto.is_function_variadic():
        raise ValueError(f"Unsupported signature {proto.spelling}")
    params = [f"{c3_type(p.type)} {snake(p.spelling)}"
              for p in cursor.get_children() if p.kind == K.PARM_DECL]
    if len(params) != len(list(proto.argument_types())):
        raise ValueError(f"Missing parameter in {cursor.spelling}")
    result = c3_type(proto.get_result())
    return f"fn {result}{' ' + name if name else ''}({', '.join(params)})"


def parse(include):
    # PyPI's libclang may be installed separately from the builtin C headers.
    args = ["-std=c23", "-ffreestanding", f"-I{include}"]
    if clang := shutil.which("clang"):
        resource = subprocess.check_output([clang, "-print-resource-dir"], text=True).strip()
        args.append(f"-resource-dir={resource}")
    unit = Index.create().parse(
        "bindings.c", args=args,
        unsaved_files=[("bindings.c", SOURCE)],
        options=TranslationUnit.PARSE_DETAILED_PROCESSING_RECORD,
    )
    errors = [str(d) for d in unit.diagnostics if d.severity >= Diagnostic.Error]
    if errors:
        raise SystemExit("\n".join(errors))
    return [c for c in unit.cursor.get_children()
            if c.location.file and Path(c.location.file.name).name in HEADERS
            and c.kind not in (K.MACRO_INSTANTIATION, K.INCLUSION_DIRECTIVE)]


def bitfield_word(first, remaining, name):
    """Map a complete word of adjacent NRI bit fields to an inline C3 bitstruct."""
    lines = ["    bitstruct : uint", "    {"]
    base = first.get_field_offsetof()
    field = first
    start = 0
    while start < 32:
        if (not field or not field.is_bitfield() or not field.spelling or base % 32
                or field.type.get_canonical().kind != T.UINT or field.get_field_offsetof() != base + start):
            raise ValueError(f"Unsupported bit field layout in {name}.{first.spelling}")
        end = start + field.get_bitfield_width()
        if end > 32:
            raise ValueError(f"Bit field crosses word boundary in {name}.{field.spelling}")
        lines.append(f"        {c3_type(field.type)} {snake(field.spelling)} : {start}..{end - 1};")
        start = end
        if start < 32:
            field = next(remaining, None)
    return lines + ["    }"]


def record(cursor, name, tests):
    """Give nested, unnamed C records stable names derived from the owning field."""
    lines = []
    fields = []
    tests.append(f"$assert {name}::size == {cursor.type.get_size()};")
    tests.append(f"$assert {name}::alignment == {cursor.type.get_align()};")
    members = iter(cursor.type.get_fields())
    for field in members:
        t = field.type
        if field.is_bitfield():
            fields.extend(bitfield_word(field, members, name))
            continue
        # libclang gives anonymous union fields a synthetic spelling containing the source path.
        if field.is_anonymous() and not field.spelling.isidentifier() and t.get_declaration().kind == K.UNION_DECL:
            fields.extend(["    union", "    {"])
            for arm in t.get_fields():
                member = snake(arm.spelling)
                fields.append(f"        {c3_type(arm.type)} {member};")
                tests.append(f"$assert $reflect({name}.{member}).offset == {cursor.type.get_offset(arm.spelling) // 8};")
            fields.append("    }")
            continue
        if not field.spelling:
            raise ValueError(f"Unsupported field {name}.{field.spelling}")
        member = snake(field.spelling)
        if t.kind == T.POINTER and t.get_pointee().kind == T.FUNCTIONPROTO:
            typ = field.spelling + "Fn"
            lines.append(f"alias {typ} = {signature(field, t.get_pointee())};")
        elif field.is_anonymous():
            typ = name + field.spelling[0].upper() + field.spelling[1:]
            lines.extend(record(t.get_declaration(), typ, tests))
        else:
            typ = c3_type(t)
        fields.append(f"    {typ} {member};")
        tests.append(f"$assert $reflect({name}.{member}).offset == {field.get_field_offsetof() // 8};")
    if lines and lines[-1]:
        lines.append("")
    kind = "union" if cursor.kind == K.UNION_DECL else "struct"
    return lines + [f"{kind} {name}", "{", *fields, "}", ""]


def generate(cursors):
    macros = {c.spelling: list(c.get_tokens())[1].spelling for c in cursors
              if c.kind == K.MACRO_DEFINITION and c.spelling in ("NRI_VERSION", "NRI_VERSION_DATE")}
    version = macros["NRI_VERSION"]
    banner = [f"// Generated from NRI v{version} by generate.py. Do not edit.",
              "// Copyright (c) 2021 NVIDIA CORPORATION. See LICENSE-NRI.txt.", "", "module nri;", ""]
    output = {header: banner.copy() for header in HEADERS}
    tests = ["module nri;", ""]
    output["NRI.h"] += [f"const VERSION = {version};", f'const VERSION_DATE = {macros["NRI_VERSION_DATE"]};',
                        "", "// NRI_CALL uses the native ABI on 64-bit targets.",
                        "$assert usz::size == 8;", ""]
    # NriEnum and NriBits generate a fixed-width typedef plus a separate enum
    # named NriName_ whose enumerators hold the values, not the storage type.
    enums = {c.spelling[:-1]: c for c in cursors if c.kind == K.ENUM_DECL}
    for c in cursors:
        lines = output[Path(c.location.file.name).name]
        if c.kind in (K.STRUCT_DECL, K.UNION_DECL):
            if c.is_definition():
                lines.append("")
                lines.extend(record(c, type_name(c.spelling), tests))
            elif c.get_definition() is None and c == c.canonical:
                lines.append(f"typedef {type_name(c.spelling)} = void;")
        elif c.kind == K.TYPEDEF_DECL:
            t = c.underlying_typedef_type
            if t.get_canonical().kind in (T.RECORD, T.ENUM):
                continue
            name = type_name(c.spelling)
            if c.spelling not in enums:
                if lines[-1].startswith("typedef "):
                    lines.append("")
                lines.append(f"alias {name} = {c3_type(t)};")
                continue
            lines.extend(["", f"typedef {name} = {c3_type(t)};"])
            tests.append(f"$assert {name}::size == {t.get_size()};")
            prefix = "" if name == "Result" else snake(name).upper() + "_"
            for item in enums[c.spelling].get_children():
                member = item.spelling.removeprefix(c.spelling + "_")
                key = "RESULT_MAX_NUM" if name == "Result" and member == "MAX_NUM" else prefix + member
                lines.append(f"const {name} {key} = ({name}){item.enum_value};")
                tests.append(f"$assert (long){key} == {item.enum_value};")
            lines.append("")
        elif c.kind == K.VAR_DECL:
            # The public static constants are integer literals or pointer sentinels.
            init = list(c.get_children())[-1]
            while init.kind in (K.UNEXPOSED_EXPR, K.CSTYLE_CAST_EXPR):
                init = list(init.get_children())[-1]
            literal = "".join(t.spelling for t in init.get_tokens())
            if literal == "(-1)" and c.type.get_canonical().kind in (T.UCHAR, T.USHORT, T.UINT, T.ULONG, T.ULONGLONG):
                literal = str((1 << (8 * c.type.get_size())) - 1)
            elif not literal.isdecimal():
                raise ValueError(f"Unsupported constant {c.spelling}")
            typ = c3_type(c.type)
            lines.append(f"const {typ} {c.spelling[4:]} = ({typ}){literal};")
        elif c.kind == K.FUNCTION_DECL:
            decl = signature(c, c.type, snake(c.spelling[3:]))
            lines.append(f'extern {decl} @cname("{c.spelling}");')
        elif c.kind not in (K.MACRO_DEFINITION, K.ENUM_DECL):
            raise ValueError(f"Unhandled declaration {c.kind}: {c.spelling}")
    files = {}
    for header, lines in output.items():
        files[ROOT / "src" / HEADERS[header]] = re.sub(r"\n{3,}", "\n\n", "\n".join(lines)).rstrip() + "\n"
    return files, "\n".join(tests) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("nri", type=Path, help="Path to an NRI checkout")
    parser.add_argument("--check", action="store_true", help="Fail on stale bindings without rewriting them")
    parser.add_argument("--abi", type=Path, help="Also emit C3 layout and value assertions for this host")
    args = parser.parse_args()
    files, tests = generate(parse(args.nri.resolve() / "Include"))
    stale = []
    for path, text in files.items():
        if args.check:
            if not path.exists() or path.read_text(encoding="utf-8") != text:
                stale.append(path.name)
        else:
            path.parent.mkdir(exist_ok=True)
            path.write_text(text, encoding="utf-8", newline="\n")
    if stale:
        raise SystemExit("Stale NRI bindings: " + ", ".join(stale))
    if args.abi:
        args.abi.write_text(tests, encoding="utf-8", newline="\n")
    print(f"{'Checked' if args.check else 'Generated'} {len(files)} files for {args.nri}")


if __name__ == "__main__":
    main()
