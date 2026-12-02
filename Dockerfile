# Headless Blender render node: CUDA base image + Blender (official Linux build, sha256-pinned) + the EGL/X libs
# Blender needs for headless rendering. Nothing is downloaded at container start.
FROM runpod/pytorch:2.4.0-py3.11-cuda12.4.1-devel-ubuntu22.04

ARG BLENDER_SERIES=5.3
ARG BLENDER_VER=5.3.0
ARG BLENDER_SHA256=dacb8264197a3f7fda6001285a5a506fc97ee943881261c2c3bd63c882f22e05

RUN apt-get update -qq \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
      libegl1 libgl1 libglu1-mesa libxkbcommon0 libsm6 libxi6 libxrender1 libxxf86vm1 libxfixes3 libxext6 libx11-6 \
      xz-utils curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*

RUN cd /tmp \
 && curl -sSfL --retry 3 -o blender.tar.xz \
      "https://download.blender.org/release/Blender${BLENDER_SERIES}/blender-${BLENDER_VER}-linux-x64.tar.xz" \
 && echo "${BLENDER_SHA256}  blender.tar.xz" | sha256sum -c - \
 && tar -C /opt -xf blender.tar.xz \
 && mv "/opt/blender-${BLENDER_VER}-linux-x64" /opt/blender \
 && rm -f blender.tar.xz \
 && /opt/blender/blender -b --factory-startup --version | head -1

LABEL org.opencontainers.image.description="Blender 5.3.0 (official Linux build) + EGL libs on a CUDA 12.4 base, for headless renders"
# The base image's start command (ssh setup) is kept unchanged.
