# syntax=docker/dockerfile:1

# All Linux tool binaries (LibRaw, SQLite, jpegtran) come from the pinned
# base-tools-debian image. This Dockerfile extracts them for Desktop/Node.
# https://github.com/photostructure/base-tools-debian

# base-tools-debian e3958b8. Digest, not tag: bump per PREFLIGHT-DEPS.md.
FROM photostructure/base-tools-debian@sha256:7b4f930d6e0f4a9a1e1a058709b17568f57db90a1a75596da3d7062dca73b21c AS base-tools

FROM scratch AS export-stage
COPY --from=base-tools /opt/photostructure/tools .
