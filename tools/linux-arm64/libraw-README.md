# Linux arm64 LibRaw tools

- LibRaw 0.22.3 source commit: `cf02d66eb5c19d4e46df7aee0582e47a4918509a`, plus the six patches in `base-tools-debian`'s `patches/libraw/`.
- Build: `base-tools-debian` commit `e3958b8` on Debian trixie with GCC 14.2.0. In that repository, run `docker build --target builder -t base-tools-debian:test .`; its Dockerfile configures LibRaw with `--enable-static --disable-lcms --disable-openmp` and links both tools with `-all-static`. Extract the published image with `bash tools/build.sh` in PhotoStructure.
- `dcraw_emu` SHA-256: `0d2a56a01e9bee679dccdfb8baebaa7b0ea9e1eebd0fac71aac65731cf17b2ed`.
- `raw-identify` SHA-256: `1cfcc4227c0b709644cbb6b00bebdbf8f77cc0d04d1c149eff8fb47be26b33e9`.
- Verified against the previous producer image with the `base-tools-debian` regression corpus.
