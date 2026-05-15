set(OSPL_SAC_GENERATED_DIR "${OSPL_GENERATED_DIR}/sac" PARENT_SCOPE)
set(OSPL_SAC_GENERATED_DIR "${OSPL_GENERATED_DIR}/sac")
set(OSPL_SAC_IDL_FILES
  dds_dcps_builtintopics
  dds_builtinTopics
  dds_namedQosTypes
)
set(OSPL_SAC_GENERATED_SOURCES)
set(OSPL_SAC_GENERATED_FILES)
foreach(idl_name IN LISTS OSPL_SAC_IDL_FILES)
  list(APPEND OSPL_SAC_GENERATED_SOURCES
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}SacDcps.c"
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}SplDcps.c"
  )
  list(APPEND OSPL_SAC_GENERATED_FILES
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}.h"
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}Dcps.h"
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}SacDcps.h"
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}SplDcps.h"
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}SacDcps.c"
    "${OSPL_SAC_GENERATED_DIR}/${idl_name}SplDcps.c"
  )
  add_custom_command(
    OUTPUT
      "${OSPL_SAC_GENERATED_DIR}/${idl_name}.h"
      "${OSPL_SAC_GENERATED_DIR}/${idl_name}Dcps.h"
      "${OSPL_SAC_GENERATED_DIR}/${idl_name}SacDcps.h"
      "${OSPL_SAC_GENERATED_DIR}/${idl_name}SplDcps.h"
      "${OSPL_SAC_GENERATED_DIR}/${idl_name}SacDcps.c"
      "${OSPL_SAC_GENERATED_DIR}/${idl_name}SplDcps.c"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_SAC_GENERATED_DIR}"
    COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_SAC_GENERATED_DIR}"
            "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
            "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/etc/idl" -N -l c -S
            "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    DEPENDS idlpp "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    VERBATIM
    COMMENT "Generating ${idl_name} SAC metadata"
  )
endforeach()
add_custom_target(ospl_sac_idl_metadata DEPENDS ${OSPL_SAC_GENERATED_FILES})

set(OSPL_SAC_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_common.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_condition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_contentFilteredTopic.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_dataReader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_dataReaderView.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_dataWriter.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_domain.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_domainParticipant.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_domainParticipantFactory.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_entity.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_errorInfo.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_genericCopyBuffer.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_genericCopyCache.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_genericCopyIn.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_genericCopyOut.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_guardCondition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_listenerDispatcher.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_loanRegistry.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_multiTopic.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_object.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_objManag.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_publisher.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_qosProvider.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_queryCondition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_readCondition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_readerCommon.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_report.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_sequence.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_static_check_kinds.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_statusCondition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_subscriber.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_topic.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_topicDescription.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_typeSupport.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sac_waitSet.c"
)
list(APPEND OSPL_SAC_SOURCES ${OSPL_SAC_GENERATED_SOURCES})

add_library(dcpssac SHARED ${OSPL_SAC_SOURCES})
add_dependencies(dcpssac ospl_sac_idl_metadata)
target_compile_definitions(dcpssac PRIVATE OSPL_BUILD_DCPSSAC)
target_include_directories(dcpssac PUBLIC
  "$<BUILD_INTERFACE:${OSPL_COMMON_INCLUDE_DIRS}>"
  "$<BUILD_INTERFACE:${OSPL_KERNEL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_IDL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_SAC_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/config/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/kernel/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/kernel/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/include>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/code>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  ${OSPL_INSTALL_COMMON_INCLUDE_DIRS}
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/kernel>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/idl>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/sac>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/config/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/sac/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/sac/include>"
)
target_link_libraries(dcpssac PRIVATE ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(dcpssac dcpssac)
