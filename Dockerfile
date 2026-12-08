FROM ubuntu:26.04

# Paths for installations
ENV CPATH="/usr/local/include"
ENV LIBRARY_PATH="/usr/local/lib64:/usr/local/lib"
ENV LD_LIBRARY_PATH="/usr/local/lib64:/usr/local/lib"

# Path to Python environment to be created
ARG PYENV=/usr/gwatpyenv

WORKDIR /temp

# Install requirements
RUN --mount=type=bind,source=apt-installs.sh,target=apt-installs.sh \
    bash apt-installs.sh

# Install ADOL-C
RUN --mount=type=bind,source=adolc-install.sh,target=adolc-install.sh \
    bash adolc-install.sh
