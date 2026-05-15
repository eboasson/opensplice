set(OSPL_DURABILITY_GENERATED_DIR "${OSPL_GENERATED_DIR}/durability")
set(OSPL_DURABILITY_ODL_GENERATED_FILES
  "${OSPL_DURABILITY_GENERATED_DIR}/_ospl_internal.c"
  "${OSPL_DURABILITY_GENERATED_DIR}/_ospl_internal.h"
  "${OSPL_DURABILITY_GENERATED_DIR}/durabilityModule2.c"
  "${OSPL_DURABILITY_GENERATED_DIR}/durabilityModule2.h"
  "${OSPL_DURABILITY_GENERATED_DIR}/kernelModule.c"
  "${OSPL_DURABILITY_GENERATED_DIR}/kernelModule.h"
  "${OSPL_DURABILITY_GENERATED_DIR}/kernelModuleI.c"
  "${OSPL_DURABILITY_GENERATED_DIR}/kernelModuleI.h"
)
add_custom_command(
  OUTPUT ${OSPL_DURABILITY_ODL_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_DURABILITY_GENERATED_DIR}"
  COMMAND /usr/bin/cpp -C
          "-I${CMAKE_SOURCE_DIR}"
          "-I${CMAKE_SOURCE_DIR}/src/kernel/code"
          "-I${CMAKE_SOURCE_DIR}/src/abstraction/os/include"
          "${CMAKE_CURRENT_SOURCE_DIR}/code/durability.odl"
          "${OSPL_DURABILITY_GENERATED_DIR}/durability.pre.odl"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_DURABILITY_GENERATED_DIR}"
          "$<TARGET_FILE:odlpp>" "${OSPL_DURABILITY_GENERATED_DIR}/durability.pre.odl"
  DEPENDS odlpp "${CMAKE_CURRENT_SOURCE_DIR}/code/durability.odl" "${CMAKE_SOURCE_DIR}/src/kernel/code/v_kernel.odl"
  VERBATIM
  COMMENT "Generating durability ODL metadata"
)
add_custom_target(ospl_durability_odl_metadata DEPENDS ${OSPL_DURABILITY_ODL_GENERATED_FILES})

set(OSPL_DURABILITY_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_actionQueue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_admin.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_capability.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_capabilityListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_client.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_configuration.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_conflict.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_conflictMonitor.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_conflictResolver.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_dcpsHeartbeatListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_dcpsPublicationListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_deleteData.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_deleteDataListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_durability.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_durabilityState.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_durabilityStateRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_durabilityStateRequestListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_element.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_eventListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_fellow.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_filter.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_group.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_groupCreationQueue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_groupHash.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_groupLocalListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_groupRemoteListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_groupsRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_groupsRequestListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_historicalData.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_historicalDataRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_historicalDataRequestListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_listener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_lock.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_mergeAction.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_mergeState.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_message.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_misc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_nameSpace.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_nameSpaces.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_nameSpacesListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_nameSpacesRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_nameSpacesRequestListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_networkAddress.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_newGroup.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_object.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_partitionTopicState.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_persistentDataListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_policy.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_pQos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_publisher.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_qos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_readerListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_readerRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_remoteReaderListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_sampleChain.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_sampleChainListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_sampleRequest.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_sampleRequestListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_statistics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_status.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_statusListener.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_store.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_storeKV.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_storeXML.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_subscriber.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_table.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/d_waitset.c"
  "${OSPL_DURABILITY_GENERATED_DIR}/durabilityModule2.c"
)

add_library(durability_lib SHARED ${OSPL_DURABILITY_SOURCES})
add_dependencies(durability_lib ospl_durability_odl_metadata ospl_core_idl_metadata)
target_compile_definitions(durability_lib PRIVATE
  OSPL_BUILD_DURABILITY
  MODEL_durabilityModule2_IMPLEMENTATION
)
target_include_directories(durability_lib PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_IDL_GENERATED_DIR}"
  "${OSPL_DURABILITY_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(durability_lib PRIVATE ddskernel ${OSPL_PLATFORM_LIBS})
ospl_apply_darwin_shared_library_properties(durability_lib durability)

add_executable(durability_service "${CMAKE_SOURCE_DIR}/src/services/executables/durability/code/mainWrapper.c")
target_include_directories(durability_service PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_IDL_GENERATED_DIR}"
  "${OSPL_DURABILITY_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(durability_service PRIVATE durability_lib ddskernel ${OSPL_PLATFORM_LIBS})
set_target_properties(durability_service PROPERTIES OUTPUT_NAME durability)
