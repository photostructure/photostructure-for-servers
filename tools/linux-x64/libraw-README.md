# Linux x64 LibRaw tools

- LibRaw 0.22.3 source commit: `cf02d66eb5c19d4e46df7aee0582e47a4918509a`, plus the six patches in `base-tools-debian`'s `patches/libraw/`.
- Build: `base-tools-debian` commit `e3958b8` on Debian trixie with GCC 14.2.0. In that repository, run `docker build --target builder -t base-tools-debian:test .`; its Dockerfile configures LibRaw with `--enable-static --disable-lcms --disable-openmp` and links both tools with `-all-static`. Extract the published image with `bash tools/build.sh` in PhotoStructure.
- `dcraw_emu` SHA-256: `bbfcf871e96ab0bfefafe6c52502211c19b8dcb3dff8671f6d8dba8f775b3e6e`.
- `raw-identify` SHA-256: `a68f39be6114ce78015b749e3da7be04bc3509737c61135788901b9e32d5ff35`.
- Verified against the previous producer image with the `base-tools-debian` regression corpus.
