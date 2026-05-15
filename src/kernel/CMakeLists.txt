set(OSPL_KERNEL_GENERATED_DIR "${OSPL_GENERATED_DIR}/kernel" PARENT_SCOPE)
set(OSPL_KERNEL_GENERATED_DIR "${OSPL_GENERATED_DIR}/kernel")
set(OSPL_KERNEL_GENERATED_FILES
  "${OSPL_KERNEL_GENERATED_DIR}/_ospl_internal.c"
  "${OSPL_KERNEL_GENERATED_DIR}/_ospl_internal.h"
  "${OSPL_KERNEL_GENERATED_DIR}/kernelModule.c"
  "${OSPL_KERNEL_GENERATED_DIR}/kernelModule.h"
  "${OSPL_KERNEL_GENERATED_DIR}/kernelModuleI.c"
  "${OSPL_KERNEL_GENERATED_DIR}/kernelModuleI.h"
)
add_custom_command(
  OUTPUT ${OSPL_KERNEL_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_KERNEL_GENERATED_DIR}"
  COMMAND /usr/bin/cpp -C
          "-I${CMAKE_SOURCE_DIR}"
          "-I${CMAKE_SOURCE_DIR}/src/abstraction/os/include"
          "${CMAKE_CURRENT_SOURCE_DIR}/code/v_kernel.odl"
          "${OSPL_KERNEL_GENERATED_DIR}/v_kernel.pre.odl"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_KERNEL_GENERATED_DIR}"
          "$<TARGET_FILE:odlpp>" "${OSPL_KERNEL_GENERATED_DIR}/v_kernel.pre.odl"
  DEPENDS odlpp "${CMAKE_CURRENT_SOURCE_DIR}/code/v_kernel.odl"
  VERBATIM
  COMMENT "Generating kernel ODL metadata"
)
add_custom_target(ospl_kernel_metadata DEPENDS ${OSPL_KERNEL_GENERATED_FILES})

set(OSPL_IDL_GENERATED_DIR "${OSPL_GENERATED_DIR}/idl" PARENT_SCOPE)
set(OSPL_IDL_GENERATED_DIR "${OSPL_GENERATED_DIR}/idl")
set(OSPL_CORE_IDL_FILES
  dds_namedQosTypes
  dds_dcps_builtintopics
  dds_builtinTopics
  client_durability
)
set(OSPL_IDL_GENERATED_FILES)
foreach(idl_name IN LISTS OSPL_CORE_IDL_FILES)
  list(APPEND OSPL_IDL_GENERATED_FILES
    "${OSPL_IDL_GENERATED_DIR}/${idl_name}SplType.h"
    "${OSPL_IDL_GENERATED_DIR}/${idl_name}SplLoad.c"
  )
  add_custom_command(
    OUTPUT
      "${OSPL_IDL_GENERATED_DIR}/${idl_name}SplType.h"
      "${OSPL_IDL_GENERATED_DIR}/${idl_name}SplLoad.c"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_IDL_GENERATED_DIR}"
    COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_IDL_GENERATED_DIR}"
            "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
            "$<TARGET_FILE:idlpp>" -l c -S -m SPLLOAD -m SPLTYPE
            "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    DEPENDS idlpp "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    VERBATIM
    COMMENT "Generating ${idl_name} C metadata"
  )
endforeach()
add_custom_target(ospl_core_idl_metadata DEPENDS ${OSPL_IDL_GENERATED_FILES})

set(OSPL_KERNEL_SOURCES
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/cmn_defaultQos.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/cmn_errorInfo.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/cmn_listenerDispatcher.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/cmn_qosProvider.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/cmn_reader.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/cmn_samplesList.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/code/cf_attribute.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/code/cf_data.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/code/cf_element.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/code/cf_node.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/code/cf_nodeList.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/parser/code/cfg_parser.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/validator/code/cfg_metaConfig.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/validator/code/cfg_metaConfigParser.c"
  "${CMAKE_SOURCE_DIR}/src/configuration/validator/code/cfg_validator.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_avgValue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_builtin.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cache.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cfAttribute.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cfData.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cfElement.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cfNode.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cmsoap.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_cmsoapStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_collection.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_configuration.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataReader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataReaderEntry.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataReaderInstance.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataReaderQuery.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataReaderSample.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataReaderStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataView.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataViewInstance.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataViewQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataViewQuery.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dataViewSample.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_dbmsconnect.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_deadLineInstanceList.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_deliveryGuard.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_deliveryService.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_deliveryServiceEntry.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_deliveryWaitList.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_durability.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_durabilityClient.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_durabilityStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_entity.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_entry.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_filter.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_fullCounter.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_group.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupCache.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupInstance.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupQueue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupQueueStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupSet.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupStore.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_groupStream.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_handle.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_historicalDataRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_index.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_instance.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_kernel.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_kernelQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_kernelStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_lease.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_leaseManager.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_leaseTime.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_lifespanAdmin.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_listener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_maxValue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_message.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_messageExt.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_messageQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_minValue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_nameSpace.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkChannelStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkHashValue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkQueue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkQueueStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkReader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkReaderEntry.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkReaderStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networking.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_networkingStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_nwbridge.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_objectLoan.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_observable.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_observer.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_orderedInstance.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_participant.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_participantQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_partition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_partitionAdmin.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_policy.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_processInfo.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_projection.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_proxy.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_public.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_publisher.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_publisherQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_qos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_query.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_queryStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_reader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_readerQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_rnr.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_rnrGroupStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_rnrStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_rnrStorageStatistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_scheduler.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_service.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_serviceManager.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_serviceState.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_spliced.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_statistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_status.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_statusCondition.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_subscriber.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_subscriberQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_threadInfo.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_time.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_timedValue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_topic.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_topicAdapter.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_topicImpl.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_topicQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_transaction.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_transactionGroup.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_typeRepresentation.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_waitset.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_writer.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_writerCache.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_writerInstance.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_writerQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_writerSample.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_writerStatistics.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_builtin.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_cfAttribute.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_cfData.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_cfElement.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_cfNode.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_cfValue.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_cmsoap.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_dataReader.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_dataView.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_dataViewQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_dbmsconnect.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_dispatcher.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_domain.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_durability.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_entity.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_group.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_groupQueue.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_handle.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_instanceHandle.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_listener.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_networkReader.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_networking.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_nwbridge.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_object.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_observable.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_participant.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_participantQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_partition.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_partitionQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_publisher.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_publisherQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_query.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_reader.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_readerQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_rnr.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_service.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_serviceManager.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_spliced.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_statusCondition.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_subscriber.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_subscriberQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_topic.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_topicQos.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_types.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_user.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_usrClock.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_usrReportPlugin.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_waitset.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_waitsetEntry.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_writer.c"
  "${CMAKE_SOURCE_DIR}/src/user/code/u_writerQos.c"
)

ospl_flex_header(OSPL_V_PARSER_HEADER
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_parser.l"
  "v__parser_"
)
ospl_bison_source(OSPL_V_PARSER_SOURCE
  "${CMAKE_CURRENT_SOURCE_DIR}/code/v_parser.y"
)
set_source_files_properties("${OSPL_V_PARSER_SOURCE}" PROPERTIES OBJECT_DEPENDS "${OSPL_V_PARSER_HEADER}")

list(APPEND OSPL_KERNEL_SOURCES
  "${OSPL_V_PARSER_SOURCE}"
  "${OSPL_KERNEL_GENERATED_DIR}/kernelModule.c"
  "${OSPL_KERNEL_GENERATED_DIR}/kernelModuleI.c"
)

add_library(ddskernel SHARED
  $<TARGET_OBJECTS:os_abstraction_obj>
  $<TARGET_OBJECTS:os_net_obj>
  $<TARGET_OBJECTS:os_utilities_obj>
  $<TARGET_OBJECTS:os_database_obj>
  $<TARGET_OBJECTS:os_serialization_obj>
  ${OSPL_KERNEL_SOURCES}
)
add_dependencies(ddskernel ospl_kernel_metadata ospl_core_idl_metadata)
target_compile_definitions(ddskernel PRIVATE
  MODEL_kernelModule_IMPLEMENTATION
  MODEL_kernelModuleI_IMPLEMENTATION
)
target_include_directories(ddskernel PUBLIC
  "$<BUILD_INTERFACE:${OSPL_COMMON_INCLUDE_DIRS}>"
  "$<BUILD_INTERFACE:${OSPL_KERNEL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_IDL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/config/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/config/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/parser/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/parser/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/validator/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/validator/include>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/code>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/include>"
  ${OSPL_INSTALL_COMMON_INCLUDE_DIRS}
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/kernel>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/idl>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/config/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/config/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/parser/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/parser/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/validator/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/validator/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/include>"
)
target_link_libraries(ddskernel PRIVATE Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(ddskernel ddskernel)
