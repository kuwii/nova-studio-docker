# ===========
#  Arguments
# ===========
# ROCm arguments
ARG ROCM_VERSION="7.0.1"
# Envmain arguments
ARG ENVMAIN_URL="https://www.modelscope.cn/models/shoujiekeji/NovaStudio/resolve/master/envmain_linux.zip"
# Nova Studio arguments
ARG AIPC_VERSION="aipc_2.0"
ARG LAUNCH_URL="https://www.firstarpc.com/download/aipc_linux/launch_novastudio.sh"
ARG BASE_URL="https://www.firstarpc.com/download/aipc_linux"
ARG VERSION_URL="${BASE_URL}/${AIPC_VERSION}"


# ==========================
#  Base Ubuntu Docker Image
# ==========================
FROM ubuntu:noble AS base-image
RUN apt-get update \
 && apt-get upgrade -y \
 && apt-get autoremove \
 && apt-get install -y wget curl unzip git


# ==========================
#  ROCm 7 Base Docker Image
# ==========================
FROM base-image AS rocm
ARG ROCM_VERSION
# Download and convert the package signing key.
RUN apt-get install -y gpg
RUN wget https://repo.radeon.com/rocm/rocm.gpg.key -O - | gpg --dearmor | tee /etc/apt/keyrings/rocm.gpg > /dev/null
# Register packages
RUN printf "deb [arch=amd64 signed-by=/etc/apt/keyrings/rocm.gpg] https://repo.radeon.com/rocm/apt/${ROCM_VERSION} noble main\ndeb [arch=amd64 signed-by=/etc/apt/keyrings/rocm.gpg] https://repo.radeon.com/graphics/${ROCM_VERSION}/ubuntu noble main\n" \
    > /etc/apt/sources.list.d/rocm.list
RUN printf "Package: *\nPin: release o=repo.radeon.com\nPin-Priority: 600" \
    > /etc/apt/preferences.d/rocm-pin-600
RUN apt-get update
# Install ROCm
RUN apt-get install -y rocm
# Set environment variables
ENV PATH="/opt/rocm/bin:$PATH" LD_LIBRARY_PATH="/opt/rocm/lib"
# Install Python
RUN apt-get install -y python3 python-is-python3 python3-setuptools python3-wheel


# ==================================
#  Nova Studio Envmain Docker Image
# ==================================
FROM base-image AS envmain
ARG ENVMAIN_URL
ARG ENVMAIN_ZIP="/tmp/envmain_linux.zip"
RUN curl -s -fL -o "${ENVMAIN_ZIP}" "${ENVMAIN_URL}" \
 && unzip -o "${ENVMAIN_ZIP}" -d "/root/" \
 && rm -f "${ENVMAIN_ZIP}"


# ==========================
#  Nova Studio Docker Image
# ==========================
FROM rocm AS nova-studio
ARG AIPC_VERSION
ARG LAUNCH_URL
ARG BASE_URL
ENV NOVASTUDIO_HOME="/root/NovaStudio_linux"
ENV NOVASTUDIO_LAUNCH_SCRIPT="${NOVASTUDIO_HOME}/launch_novastudio.sh"
ENV VERSION_URL="${BASE_URL}/${AIPC_VERSION}"
COPY --from=envmain "/root/envmain" "/root/envmain"
RUN mkdir -p "/root/NovaStudio_linux"
RUN curl -s -fL -o "${NOVASTUDIO_LAUNCH_SCRIPT}" "${LAUNCH_URL}" \
 && chmod +x "${NOVASTUDIO_LAUNCH_SCRIPT}"
RUN mkdir -p "/root/.local/bin"
COPY ./install-module.sh "/root/.local/bin/install-novastudio-module"
RUN chmod +x "/root/.local/bin/install-novastudio-module"
ENV PATH="/root/.local/bin:$PATH"
# Nova Studio will set its icon within system tray through pystray. But docker container does not have the GUI environment. Therefore use this workaround to mock an empty implementation.
RUN rm -rf /root/envmain/lib/python3.11/site-packages/pystray/* \
 && echo "class Icon: pass" > /root/envmain/lib/python3.11/site-packages/pystray/__init__.py
WORKDIR "${NOVASTUDIO_HOME}"
RUN install-novastudio-module novalauncher
RUN install-novastudio-module sysll
RUN install-novastudio-module openwebui
RUN "${NOVASTUDIO_HOME}/openwebui/openwebui.sh"
RUN install-novastudio-module comfyui
RUN "${NOVASTUDIO_HOME}/comfyui/comfyui.sh"
RUN install-novastudio-module aippt
RUN "${NOVASTUDIO_HOME}/aippt/aippt.sh"
