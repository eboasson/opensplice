set(OSPL_C99_GENERATED_DIR "${OSPL_GENERATED_DIR}/c99" PARENT_SCOPE)
set(OSPL_C99_GENERATED_DIR "${OSPL_GENERATED_DIR}/c99")
set(OSPL_C99_IDL_FILES
  dds_dcps_builtintopics
  dds_builtinTopics
  dds_namedQosTypes
  dds_predefTypes
  dds_IoTData
)
set(OSPL_C99_GENERATED_FILES)
foreach(idl_name IN LISTS OSPL_C99_IDL_FILES)
  list(APPEND OSPL_C99_GENERATED_FILES
    "${OSPL_C99_GENERATED_DIR}/${idl_name}.h"
    "${OSPL_C99_GENERATED_DIR}/${idl_name}Dcps.h"
    "${OSPL_C99_GENERATED_DIR}/${idl_name}SacDcps.h"
    "${OSPL_C99_GENERATED_DIR}/${idl_name}SplDcps.h"
    "${OSPL_C99_GENERATED_DIR}/${idl_name}Dcps.c"
    "${OSPL_C99_GENERATED_DIR}/${idl_name}SacDcps.c"
    "${OSPL_C99_GENERATED_DIR}/${idl_name}SplDcps.c"
  )
  add_custom_command(
    OUTPUT
      "${OSPL_C99_GENERATED_DIR}/${idl_name}.h"
      "${OSPL_C99_GENERATED_DIR}/${idl_name}Dcps.h"
      "${OSPL_C99_GENERATED_DIR}/${idl_name}SacDcps.h"
      "${OSPL_C99_GENERATED_DIR}/${idl_name}SplDcps.h"
      "${OSPL_C99_GENERATED_DIR}/${idl_name}Dcps.c"
      "${OSPL_C99_GENERATED_DIR}/${idl_name}SacDcps.c"
      "${OSPL_C99_GENERATED_DIR}/${idl_name}SplDcps.c"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_C99_GENERATED_DIR}"
    COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_C99_GENERATED_DIR}"
            "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
            "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/etc/idl" -N -l c99 -S
            "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    DEPENDS idlpp "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    VERBATIM
    COMMENT "Generating ${idl_name} C99 metadata"
  )
endforeach()
add_custom_target(ospl_c99_idl_metadata DEPENDS ${OSPL_C99_GENERATED_FILES})

set(OSPL_C99_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_alloc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_condition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_datareader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_datawriter.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_domainParticipant.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_entity.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_error.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_loanRegistry.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_main.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_publisher.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_qos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_qosprovider.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_report.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_status.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_subscriber.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_time.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_topic.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_waitset.c"
)
list(APPEND OSPL_C99_SOURCES
  "${OSPL_C99_GENERATED_DIR}/dds_predefTypesDcps.c"
  "${OSPL_C99_GENERATED_DIR}/dds_predefTypesSacDcps.c"
  "${OSPL_C99_GENERATED_DIR}/dds_predefTypesSplDcps.c"
  "${OSPL_C99_GENERATED_DIR}/dds_IoTDataDcps.c"
  "${OSPL_C99_GENERATED_DIR}/dds_IoTDataSacDcps.c"
  "${OSPL_C99_GENERATED_DIR}/dds_IoTDataSplDcps.c"
)

add_library(dcpsc99 SHARED ${OSPL_C99_SOURCES})
add_dependencies(dcpsc99 ospl_c99_idl_metadata dcpssac)
target_compile_definitions(dcpsc99 PRIVATE OSPL_BUILD_DCPSC99)
target_include_directories(dcpsc99 PUBLIC
  "$<BUILD_INTERFACE:${OSPL_COMMON_INCLUDE_DIRS}>"
  "$<BUILD_INTERFACE:${OSPL_KERNEL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_IDL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_SAC_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_C99_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/config/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/kernel/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/kernel/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/sac/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/sac/include>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/code>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  ${OSPL_INSTALL_COMMON_INCLUDE_DIRS}
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/kernel>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/idl>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/sac>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/c99>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/config/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/sac/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/sac/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/c99/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/c99/include>"
)
target_link_libraries(dcpsc99 PRIVATE dcpssac ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(dcpsc99 dcpsc99)
