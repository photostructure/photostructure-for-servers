# LibRaw `dcraw_emu` and `raw-identify`

Built locally for x86_64 from the LibRaw
[`0.22.3`](https://github.com/LibRaw/LibRaw/releases/tag/0.22.3) release plus
the six patches in `patches/libraw/` of
[`base-tools-debian`](https://github.com/photostructure/base-tools-debian)
commit `e3958b8`.

Source archive:

- URL: <https://github.com/LibRaw/LibRaw/archive/refs/tags/0.22.3.tar.gz>
- SHA-256: `7edf96c5b70cff88980a02ab0fc8af125cb6a4a377985573c654439d9d02355c`

These executables were compiled locally, not downloaded as binaries.

## Reproduce

```sh
brew install autogen autoconf automake libtool pkg-config cmake nasm

SCRATCH="$(mktemp -d /tmp/phstr-libraw-x64-XXXXXX)"
LIBRAW_VERSION="0.22.3"
JPEG_VERSION="3.2.0"
# The oldest macOS PhotoStructure supports. The default is the build machine's.
export MACOSX_DEPLOYMENT_TARGET=12.0

curl -fsSL -o "$SCRATCH/LibRaw.tar.gz" \
  "https://github.com/LibRaw/LibRaw/archive/refs/tags/$LIBRAW_VERSION.tar.gz"
curl -fsSL -o "$SCRATCH/libjpeg-turbo.tar.gz" \
  "https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/$JPEG_VERSION/libjpeg-turbo-$JPEG_VERSION.tar.gz"
tar -xzf "$SCRATCH/LibRaw.tar.gz" -C "$SCRATCH"
tar -xzf "$SCRATCH/libjpeg-turbo.tar.gz" -C "$SCRATCH"
git clone https://github.com/photostructure/base-tools-debian "$SCRATCH/base-tools"
git -C "$SCRATCH/base-tools" checkout e3958b8

LIBRAW_SOURCE="$SCRATCH/LibRaw-$LIBRAW_VERSION"
JPEG_SOURCE="$SCRATCH/libjpeg-turbo-$JPEG_VERSION"
JPEG_BUILD="$SCRATCH/jpeg-x64"
LIBRAW_BUILD="$SCRATCH/libraw-x64"

cmake -S "$JPEG_SOURCE" -B "$JPEG_BUILD" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_OSX_ARCHITECTURES=x86_64 \
  -DENABLE_SHARED=FALSE \
  -DENABLE_STATIC=TRUE
cmake --build "$JPEG_BUILD" --parallel 8

cd "$LIBRAW_SOURCE"
for p in "$SCRATCH"/base-tools/patches/libraw/*.patch; do
  patch -p1 -F0 < "$p" || exit 1
done
autoreconf -fiv
mkdir -p "$LIBRAW_BUILD"
cd "$LIBRAW_BUILD"
env CC=/usr/bin/clang CXX=/usr/bin/clang++ \
  CPPFLAGS="-I$JPEG_SOURCE/src -I$JPEG_BUILD" \
  CFLAGS="-arch x86_64" \
  CXXFLAGS="-arch x86_64" \
  LDFLAGS="-arch x86_64 -L$JPEG_BUILD" \
  "$LIBRAW_SOURCE/configure" \
    --host=x86_64-apple-darwin \
    --enable-static --disable-shared --enable-jpeg \
    --disable-lcms --disable-openmp
make -j8 LIBS="-ljpeg -lz -lm -lc++"
strip bin/dcraw_emu bin/raw-identify
```

## Verification

- `dcraw_emu` SHA-256: `2568a2c5a4238855b4e43ae70e2ee50ae46d5b64ef4554307fab0c299f06e31e`
- `raw-identify` SHA-256: `ad0e8a624b5ebc7eb57538fee2f5c2d6739dbb57867b6638afbfcef192e6975a`
- Both are x86_64 Mach-O executables whose dynamic dependencies are only
  `/usr/lib/libz.1.dylib`, `/usr/lib/libSystem.B.dylib`, and
  `/usr/lib/libc++.1.dylib`.
- Both target macOS 12.0 (`otool -l`, `minos`).
- Under Rosetta, `raw-identify` and `dcraw_emu -T -o 1 -j -q 0 -w` gave the same
  output as the 0.22.2 tools on all 67 files in `examples/Raw` with a RAW
  extension.
- On an Intel Mac with macOS 15.8.5, they gave the same output as the 0.22.2 tools
  on 18 of those files, including every CR3.
