set(OSPL_CMAGENT_GENERATED_DIR "${OSPL_GENERATED_DIR}/cmagent")
set(OSPL_CMAGENT_IDL_GENERATED_FILES
  "${OSPL_CMAGENT_GENERATED_DIR}/dds_builtinTopics.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/dds_builtinTopicsDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/dds_builtinTopicsSacDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/dds_builtinTopicsSacDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/dds_builtinTopicsSplDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/dds_builtinTopicsSplDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agent.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentSacDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentSacDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentSplDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentSplDcps.h"
)
set(OSPL_CMAGENT_METRICS_IDL_GENERATED_FILES
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metrics.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsSacDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsSacDcps.h"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsSplDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsSplDcps.h"
)
add_custom_command(
  OUTPUT ${OSPL_CMAGENT_METRICS_IDL_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_CMAGENT_GENERATED_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_CMAGENT_GENERATED_DIR}"
          "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/etc/idl" -N -l c -S
          "${CMAKE_SOURCE_DIR}/etc/idl/vortex_metrics.idl"
  DEPENDS idlpp "${CMAKE_SOURCE_DIR}/etc/idl/vortex_metrics.idl"
  VERBATIM
  COMMENT "Generating cmagent metrics IDL metadata"
)
add_custom_command(
  OUTPUT ${OSPL_CMAGENT_IDL_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_CMAGENT_GENERATED_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_CMAGENT_GENERATED_DIR}"
          "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/etc/idl" -N -l c -S
          "${CMAKE_SOURCE_DIR}/etc/idl/vortex_agent.idl"
  DEPENDS
    idlpp
    "${CMAKE_SOURCE_DIR}/etc/idl/vortex_agent.idl"
    ${OSPL_CMAGENT_METRICS_IDL_GENERATED_FILES}
  VERBATIM
  COMMENT "Generating cmagent IDL metadata"
)
add_custom_target(ospl_cmagent_idl_metadata DEPENDS
  ${OSPL_CMAGENT_IDL_GENERATED_FILES}
  ${OSPL_CMAGENT_METRICS_IDL_GENERATED_FILES}
)

set(OSPL_CMAGENT_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cma_configuration.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cma_log.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cma_object.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cma_service.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cma_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cma_util.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsSacDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_metricsSplDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentSacDcps.c"
  "${OSPL_CMAGENT_GENERATED_DIR}/vortex_agentSplDcps.c"
)

add_library(cmagent_lib SHARED ${OSPL_CMAGENT_SOURCES})
add_dependencies(cmagent_lib ospl_cmagent_idl_metadata ospl_sac_idl_metadata)
target_compile_definitions(cmagent_lib PRIVATE OSPL_BUILD_CMAGENT_SERVICE)
target_include_directories(cmagent_lib PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_IDL_GENERATED_DIR}"
  "${OSPL_SAC_GENERATED_DIR}"
  "${OSPL_CMAGENT_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/code"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/include"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/configuration/parser/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(cmagent_lib PRIVATE dcpssac ddskernel ${OSPL_PLATFORM_LIBS})
ospl_apply_darwin_shared_library_properties(cmagent_lib cmagent)
