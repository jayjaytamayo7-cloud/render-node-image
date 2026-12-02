# render-node-image

A container image for headless Blender rendering on GPU cloud machines: a CUDA 12.4 base image plus the official
Blender 5.3.0 Linux build (sha256-pinned) and the EGL/X libraries it needs. Nothing is downloaded when the container starts.

Built by GitHub Actions and published to `ghcr.io/<owner>/render-node-image:blender-5.3.0`.

Blender is licensed under the GNU GPL; see https://www.blender.org/about/license/.
