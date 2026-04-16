#
#  Makefile for TestCICD project
#

SHELL=/bin/sh

# build
.build-conf: .pre-build
	${MAKE}  -f nbproject/Makefile-default.mk dist/default/production/TestCICD.X.production.hex

.pre-build:
# Add your pre-build steps here

# clean
.clean-conf:
	${MAKE}  -f nbproject/Makefile-default.mk SUBPROJECTS= .clean-post

# all
.build-impl: .build-conf

.clean-impl: .clean-conf

#include nbproject/Makefile-impl.mk
include nbproject/Makefile-impl.mk
