#
# Makefile-impl.mk
#
# Include this file in the main Makefile
#

# Environment
MKDIR=mkdir
CP=cp
CCADMIN=CCadmin

# build
.build-impl: .build-pre .validate-conf .build-conf .build-post

.build-pre:
# Add pre-build steps here

.build-post:
# Add post-build steps here

.build-conf:
	${MAKE} -f nbproject/Makefile-${CONF}.mk SUBPROJECTS=${SUBPROJECTS} .build-subprojects
	${MAKE} -f nbproject/Makefile-${CONF}.mk dist/${CONF}/production/TestCICD.X.production.hex

# clean
.clean-impl: .clean-pre .validate-conf .clean-conf .clean-post

.clean-pre:
# Add pre-clean steps here

.clean-post:
# Add post-clean steps here

.clean-conf:
	${MAKE} -f nbproject/Makefile-${CONF}.mk SUBPROJECTS=${SUBPROJECTS} .clean-subprojects

# validate configuration
.validate-conf:
	@if [ ! -f nbproject/Makefile-${CONF}.mk ]; \
	then \
	    echo ""; \
	    echo "Error: Configuration '${CONF}' not found."; \
	    echo ""; \
	    exit 1; \
	fi

DEFAULTCONF=default
CONF?=${DEFAULTCONF}
SUBPROJECTS=

include nbproject/Makefile-variables.mk
