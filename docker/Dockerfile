# =============================================================================
# MPLAB X Build Environment
# Auto-configured by setup-cicd.sh -c github
#
# Compiler: XC16 2.10
# DFP: Not detected (legacy device or Makefiles not generated)
# Image: dspmaster/mplabx-xc16:2.10
#
# To customize:
#   1. Verify the download URL is correct for your compiler version
#   2. Adjust any compiler-specific settings as needed
#
# Download URLs can be found at:
#   Compilers: https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers/downloads-documentation
#   DFPs: https://packs.download.microchip.com/
# =============================================================================

FROM ubuntu:22.04

LABEL maintainer="dspmaster"
LABEL description="MPLAB X build environment with XC16 compiler"
LABEL compiler="XC16"
LABEL compiler-version="2.10"

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install required dependencies
RUN apt-get update && apt-get install -y \
    make \
    wget \
    unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# XC16 2.10 Installation
# =============================================================================

ENV XC16_VERSION=2.10
ENV COMPILER_URL=https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/xc16-v2.10-full-install-linux64-installer.run

RUN wget -q "${COMPILER_URL}" -O /tmp/compiler-installer.run && chmod +x /tmp/compiler-installer.run && /tmp/compiler-installer.run --mode unattended --netservername "" && rm /tmp/compiler-installer.run

ENV PATH="/opt/microchip/xc16/v${XC16_VERSION}/bin:$PATH"

# =============================================================================
# Device Family Pack (DFP) Installation
# =============================================================================

# Install DFP: dsPIC33CK-MP_DFP v1.15.423
ENV DFP_NAME=dsPIC33CK-MP_DFP
ENV DFP_VERSION=1.15.423

RUN mkdir -p /opt/microchip/packs/Microchip/${DFP_NAME}/${DFP_VERSION} \
    && wget -q "https://packs.download.microchip.com/Microchip.${DFP_NAME}.${DFP_VERSION}.atpack" -O /tmp/dfp.atpack \
    && unzip -q /tmp/dfp.atpack -d /opt/microchip/packs/Microchip/${DFP_NAME}/${DFP_VERSION} \
    && rm /tmp/dfp.atpack

# Set working directory
WORKDIR /project

# Default command - show compiler version
CMD ["make", "--version"]
