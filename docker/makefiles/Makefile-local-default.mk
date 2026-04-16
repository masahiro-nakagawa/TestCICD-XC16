#
# Makefile-local-default.mk
#
# Local machine-specific paths - Windows version
# This file will be converted to Linux paths by prepare-docker-makefiles.sh
#

# Compiler paths (Windows)
# These will be converted to /opt/microchip/xc16/v2.10/bin by the CI script
PATH_TO_IDE_BIN=/opt/microchip/xc16/v2.10/bin
MP_CC_DIR=/opt/microchip/xc16/v2.10/bin

# DFP path (Windows)
# This will be converted to /opt/microchip/packs/Microchip/dsPIC33CK-MP_DFP/1.15.423 by the CI script
DFP_DIR=/opt/microchip/packs/Microchip/dsPIC33CK-MP_DFP/1.15.423
