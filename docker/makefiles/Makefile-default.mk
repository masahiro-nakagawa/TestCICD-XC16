#
# Makefile-default.mk
#
# Build rules for default configuration
#

include nbproject/Makefile-local-default.mk

# Environment
MKDIR=mkdir -p
RM=rm -f
MV=mv
CP=cp

# Macros
CND_CONF=default
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=dist/${CND_CONF}/${IMAGE_TYPE}/TestCICD.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files
SOURCEFILES=main.c

# Object Files
OBJECTFILES=${OBJECTDIR}/main.o

# Compiler and linker definitions
MP_PROCESSOR_OPTION=33CK256MP508
MP_LINKER_FILE_OPTION=,--script=p33CK256MP508.gld
MP_CC="${MP_CC_DIR}/xc16-gcc"
MP_CPPC="${MP_CC_DIR}/xc16-g++"
MP_LD="${MP_CC_DIR}/xc16-ld"
MP_AR="${MP_CC_DIR}/xc16-ar"
MP_AS="${MP_CC_DIR}/xc16-as"
MP_CC_DIR="${PATH_TO_IDE_BIN}"
DEP_GEN=-MP -MMD -MF
MP_EXTRA_LD_PRE=
MP_EXTRA_LD_POST=

# Build targets
.build-conf: ${BUILD_SUBPROJECTS}
	${MAKE} -f nbproject/Makefile-default.mk ${DISTDIR}/TestCICD.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

# Compile main.c
${OBJECTDIR}/main.o: main.c nbproject/Makefile-${CND_CONF}.mk
	@${MKDIR} ${OBJECTDIR}
	${MP_CC} -c main.c -o ${OBJECTDIR}/main.o -mcpu=${MP_PROCESSOR_OPTION} ${DEP_GEN} "${OBJECTDIR}/main.o.d" -mno-eds-warn -g -omf=elf -DXPRJ_default=${CND_CONF} -O0 -msmart-io=1 -Wall -msfr-warn=off -mdfp="${DFP_DIR}/xc16"

# Link
${DISTDIR}/TestCICD.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}: ${OBJECTFILES}
	@${MKDIR} ${DISTDIR}
	${MP_CC} -o ${DISTDIR}/TestCICD.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES} -mcpu=${MP_PROCESSOR_OPTION} -omf=elf -DXPRJ_default=${CND_CONF} -Wl,--local-stack,,--defsym=__MPLAB_BUILD=1,${MP_LINKER_FILE_OPTION},--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/TestCICD.X.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}/xc16"
	${MP_CC_DIR}/xc16-bin2hex ${DISTDIR}/TestCICD.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} -a -omf=elf -mdfp="${DFP_DIR}/xc16"

# Clean
.clean-post:
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Subprojects
.build-subprojects:

.clean-subprojects:
