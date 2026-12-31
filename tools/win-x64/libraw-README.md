# LibRaw

`dcraw_emu.exe`, `raw-identify.exe` and `libraw.dll`, built locally for x64 from
the LibRaw [`0.22.3`](https://github.com/LibRaw/LibRaw/releases/tag/0.22.3)
release plus the six patches in `patches/libraw/` of
[`base-tools-debian`](https://github.com/photostructure/base-tools-debian)
commit `e3958b8`. Upstream's `LibRaw-0.22.3-Win64.zip` doesn't have those fixes.

Source archive:

- URL: <https://github.com/LibRaw/LibRaw/archive/refs/tags/0.22.3.tar.gz>
- SHA-256: `7edf96c5b70cff88980a02ab0fc8af125cb6a4a377985573c654439d9d02355c`

## Reproduce

In `cmd.exe`, from a new folder, with Git and the Visual Studio 2022 C++ tools
installed:

```bat
curl -fsSL -o LibRaw.tar.gz https://github.com/LibRaw/LibRaw/archive/refs/tags/0.22.3.tar.gz
tar -xzf LibRaw.tar.gz
git clone https://github.com/photostructure/base-tools-debian base-tools
git -C base-tools checkout e3958b8
cd LibRaw-0.22.3
for %p in (..\base-tools\patches\libraw\*.patch) do "%ProgramFiles%\Git\usr\bin\patch.exe" --binary -p1 -F0 -i "%p"
"%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
mkdir bin lib object
nmake -f Makefile.msvc bin\libraw.dll bin\dcraw_emu.exe bin\raw-identify.exe
```

Check that `patch` reports no failure. `Makefile.msvc` is unchanged, so JPEG, LCMS and
OpenMP support stay off, as in upstream's zip.

## Verification

- `dcraw_emu.exe` SHA-256: `74f31b57a995b7633d2518df82bf4fd0b8f506b6d9ce650a505f1e3e81f58aed`
- `raw-identify.exe` SHA-256: `e1a02d1420251bced1e44647ccd7032490eb0fb2330b30ac950f13db7f871df0`
- `libraw.dll` SHA-256: `1af65646c8c53403261ae2fe4f150a1d43631c79d90669906f3b2de31ffb1bcc`
- `dumpbin` reports x64 PE files. The executables depend on `libraw.dll`, the
  Microsoft C++ runtime, the Universal CRT, and Windows system DLLs. The DLL has
  only Microsoft runtime and Windows system dependencies and does not import an
  OpenMP runtime.
- `raw-identify` and `dcraw_emu -T -o 1 -j -q 0 -w` gave the same output as the
  0.22.2 tools on all 67 files in `examples/Raw` with a RAW extension.
