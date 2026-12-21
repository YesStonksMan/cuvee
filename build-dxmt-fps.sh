#!/bin/bash
# SPDX-License-Identifier: LGPL-2.1-or-later
# Optional DXMT 0.81 build for Steam's own FPS display. Run after build-wine.sh.
set -euo pipefail
cd "$(dirname "$0")"
root="$PWD"
src=src/dxmt-v0.81-src
archive=src/dxmt-v0.81.tar.gz
winebuild="$root/build/wine/tools/winebuild/winebuild"
rev=ca4f7fb1865e8b5bf4e09026ed1763898b2e6709
[ -x "$winebuild" ] || { echo "Run build-wine.sh first" >&2; exit 1; }
[ "$(git -C "$src" rev-parse HEAD)" = "$rev" ] || { echo "Expected DXMT v0.81" >&2; exit 1; }
headers=$(git -C "$src" rev-parse HEAD:include/native/directx)
[ "$(git -C "$src/include/native/directx" rev-parse HEAD)" = "$headers" ] ||
  { echo "Initialize DXMT's pinned include/native/directx submodule" >&2; exit 1; }
echo "476e59eccd974c3dc74510ea8a9d8d923684414ff1a67c3c76d919cc05eccbe3  $archive" | shasum -a 256 -c -

# Build the pinned revisions in isolation, regardless of local edits to either checkout.
mkdir -p dist/lib
tmp=$(mktemp -d "$root/build/dxmt-fps.XXXXXXXX")
cleanup() {
  if [ -d "$tmp/previous" ] && [ ! -e dist/lib/dxmt ]; then
    mv "$tmp/previous" dist/lib/dxmt || return 1
  fi
  rm -rf "$tmp"
}
trap cleanup EXIT
mkdir -p "$tmp/src" "$tmp/llvm/include" "$tmp/llvm/lib" "$tmp/runtime"
git -C "$src" archive "$rev" | tar -xf - -C "$tmp/src"
mkdir -p "$tmp/src/include/native/directx"
git -C "$src/include/native/directx" archive "$headers" | tar -xf - -C "$tmp/src/include/native/directx"
patch -d "$tmp/src" -p1 -f < patches/dxmt/steam-present.patch
tar -xzf "$archive" -C "$tmp/runtime" --strip-components=1 --exclude '*/aarch64-*'
dll="$tmp/runtime/x86_64-windows/d3d11.dll"

# Only the Windows D3D11 code changes. Reuse the matching Metal library so
# the Mac needs neither the Metal compiler nor a native LLVM build.
python3 - "$dll" "$tmp/src/src/dxmt" <<'PY'
from pathlib import Path
import hashlib, struct, sys
dll = Path(sys.argv[1]).read_bytes()
folder = Path(sys.argv[2])
start = dll.index(b"MTLB")
size = struct.unpack_from("<Q", dll, start + 16)[0]
lib = dll[start:start+size]
if hashlib.sha256(lib).hexdigest() != "dc61ed7be50531806b8cc53cdbe537237328008ee5c377b4ceeded84a15ba7a6":
    sys.exit("Unexpected DXMT Metal library")
(folder / "dxmt_command.metallib").write_bytes(lib)
# An exported tree would otherwise pick up the parent Cuvee commit ID.
version = folder.parents[1] / "version.h.in"
version.write_text(version.read_text().replace("@VCS_TAG@", "v0.81-cuvee-fps"))
build = folder / "meson.build"
text = build.read_text()
a, b = text.index("dxmt_shaders ="), text.index("dxmt_shaders_header =")
build.write_text(text[:a] + "dxmt_shaders_lib = files('dxmt_command.metallib')\n" + text[b:])
PY
meson setup --cross-file "$tmp/src/build-win64.txt" -Dnative_llvm_path="$tmp/llvm" \
  -Dwine_build_path="$root/build/wine" --buildtype release "$tmp/build" "$tmp/src"
target=src/d3d11/d3d11.dll
ninja -j "${JOBS:-3}" -C "$tmp/build" "$target"
x86_64-w64-mingw32-strip -o "$dll" "$tmp/build/$target"
"$winebuild" --builtin "$dll"
python3 tests/steam-present.py "$tmp/build/$target" "$dll"

# Keep the old engine available until the new one has passed verification.
if [ -d dist/lib/dxmt ]; then mv dist/lib/dxmt "$tmp/previous"; fi
touch "$tmp/runtime/.cuvee-dxmt-fps"
mv "$tmp/runtime" dist/lib/dxmt
echo "DXMT 0.81 with the Steam FPS fix is in dist/lib/dxmt"
