#!/usr/bin/env bash

LLMODELS_CACHE=~/.cache/NovaStudio/llmodels
COMFYUI_CACHE=~/.cache/NovaStudio/comfyui/models

if [[ ! -d "${LLMODELS_CACHE}" ]]; then
  mkdir -p "${LLMODELS_CACHE}"
fi
if [[ ! -d "${COMFYUI_CACHE}" ]]; then
  mkdir -p "${COMFYUI_CACHE}"
fi

docker run -it \
  --device=/dev/kfd \
  --device=/dev/dri \
  --group-add video \
  --shm-size 32G \
  --security-opt seccomp=unconfined \
  --security-opt apparmor=unconfined \
  --cap-add=SYS_PTRACE \
  --name nova-studio \
  -v ${LLMODELS_CACHE}:/root/.llmodels \
  -v ${COMFYUI_CACHE}:/root/NovaStudio_linux/comfyui/models \
  -p 1234:1234 \
  -p 1245:1245 \
  -p 1278:1278 \
  -p 5000:5000 \
  -p 5050:5050 \
  -p 5100:5100 \
  -p 5173:5173 \
  -p 8080:8080 \
  -p 8188:8188 \
  -p 8388:8388 \
  -p 8888:8888 \
  -p 9003:9003 \
  kuwii/nova-studio:latest
