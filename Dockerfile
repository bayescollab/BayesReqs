FROM ubuntu:26.04

# Path to Python environment to be created
ARG PYENV=/usr/gwatpyenv

WORKDIR /temp

# Install requirements
RUN --mount=type=bind,source=apt-installs.sh,target=apt-installs.sh \
    bash apt-installs.sh

# Install ADOL-C
COPY adolc-install.sh ./
RUN --mount=type=bind,source=adolc-install.sh,target=adolc-install.sh \
    bash adolc-install.sh
