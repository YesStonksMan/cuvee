#!/usr/bin/env python3
# SPDX-License-Identifier: LGPL-2.1-or-later
"""Check the x64 DXMT entry points used by the Steam overlay, including MetalFX."""
from pathlib import Path
import re
import subprocess
import sys

def tool(name, *args):
    return subprocess.check_output(["x86_64-w64-mingw32-" + name, *args], text=True)

def text_section(path):
    row = next(line for line in tool("objdump", "-h", path).splitlines()
               if re.match(r"\s*\d+\s+\.text\s", line))
    size, base, _, offset = (int(x, 16) for x in row.split()[2:6])
    return base, path.read_bytes()[offset:offset+size]

def check(symbols, binary):
    base, code = text_section(binary)
    if symbols != binary and (base, code) != text_section(symbols):
        sys.exit("DLL code does not match the unstripped build")
    names = tool("nm", "-C", symbols)
    matches = re.findall(r"^([0-9a-fA-F]+) T dxmt::MTLD3D11SwapChain<(true|false)>::(Present1?)\(", names, re.M)
    if len(matches) != 4 or len({(fx, name) for _, fx, name in matches}) != 4:
        sys.exit("Expected Present and Present1 in both DXMT swap chains (use unstripped symbols)")
    entries = set()
    for address, fx, name in matches:
        pc = int(address, 16)
        start = pc - base
        if not 0 <= start < len(code) or pc in entries:
            sys.exit("Missing or merged entry point: " + name)
        entries.add(pc)
        if code[start] in (0xe9, 0xeb):
            size = 4 if code[start] == 0xe9 else 1
            dst = pc + 1 + size + int.from_bytes(code[start+1:start+1+size], "little", signed=True)
            sys.exit(f"FAIL MetalFX={fx} {name} is a jump to {dst:#x}, expected an independent function")
    print("PASS 4 distinct DXMT Present entries without jump stubs")

if __name__ == "__main__":
    root = Path(__file__).resolve().parents[1]
    symbols = Path(sys.argv[1]) if len(sys.argv) > 1 else root / "src/dxmt-v0.81-src/build/src/d3d11/d3d11.dll"
    check(symbols, Path(sys.argv[2]) if len(sys.argv) > 2 else symbols)
