# syntax=docker/dockerfile:1.6
ARG ISAAC_SIM_VER=2023.1.1
FROM nvcr.io/nvidia/isaac-sim:${ISAAC_SIM_VER}

SHELL ["/bin/bash", "-lc"]
ENV ACCEPT_EULA=Y \
    PRIVACY_CONSENT=Y \
    _NO_PROMPT=1 \
    ISAAC_PATH=/isaac-sim \
    NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=all

# Optional: extra Python deps for demos/logging
RUN ${ISAAC_PATH}/python.sh -m pip install --no-cache-dir \
      numpy pandas tqdm && \
    rm -rf /root/.cache/pip

# Default working dir for mounted projects/assets
WORKDIR /workspace

# Default command: headless run + example (change to your preferred demo)
# Example script path may vary by version; override CMD in compose as needed.
CMD ["/isaac-sim/runheadless.sh"]
