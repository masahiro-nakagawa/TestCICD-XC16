#
# Makefile-impl.mk
#
# Implementation makefile included by main Makefile
#

# Environment
MKDIR=mkdir -p
CP=cp
CCADMIN=CCadmin

# Configuration - can be overridden via CONF=xxx
DEFAULTCONF=default
CONF?=${DEFAULTCONF}

# Include configuration-specific variables
include nbproject/Makefile-variables.mk

# build
.build-impl: .build-pre .validate-conf .build-conf .build-post

.build-pre:
# Add pre-build steps here

.build-post:
# Add post-build steps here

.build-conf:
	${MAKE} -f nbproject/Makefile-${CONF}.mk

# clean
.clean-impl: .clean-pre .validate-conf .clean-conf .clean-post

.clean-pre:
# Add pre-clean steps here

.clean-post:
# Add post-clean steps here

.clean-conf:
	${MAKE} -f nbproject/Makefile-${CONF}.mk .clean-post

# validate configuration
.validate-conf:
	@if [ ! -f nbproject/Makefile-${CONF}.mk ]; \
	then \
	    echo ""; \
	    echo "Error: Configuration '${CONF}' not found."; \
	    echo ""; \
	    exit 1; \
	fi

# Default targets
all: .build-impl
clean: .clean-impl
