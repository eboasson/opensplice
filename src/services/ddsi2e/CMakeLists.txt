set(OSPL_DDSI2_GENERATED_DIR "${OSPL_GENERATED_DIR}/ddsi2e")
set(OSPL_DDSI2_ODL_GENERATED_FILES
  "${OSPL_DDSI2_GENERATED_DIR}/_ospl_internal.c"
  "${OSPL_DDSI2_GENERATED_DIR}/_ospl_internal.h"
  "${OSPL_DDSI2_GENERATED_DIR}/q_osplserModule.c"
  "${OSPL_DDSI2_GENERATED_DIR}/q_osplserModule.h"
)
add_custom_command(
  OUTPUT ${OSPL_DDSI2_ODL_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_DDSI2_GENERATED_DIR}"
  COMMAND /usr/bin/cpp -C
          "-I${CMAKE_SOURCE_DIR}"
          "-I${CMAKE_SOURCE_DIR}/src/abstraction/os/include"
          "${CMAKE_CURRENT_SOURCE_DIR}/code/q_osplserModule.odl"
          "${OSPL_DDSI2_GENERATED_DIR}/q_osplserModule.pre.odl"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_DDSI2_GENERATED_DIR}"
          "$<TARGET_FILE:odlpp>" "${OSPL_DDSI2_GENERATED_DIR}/q_osplserModule.pre.odl"
  DEPENDS odlpp "${CMAKE_CURRENT_SOURCE_DIR}/code/q_osplserModule.odl"
  VERBATIM
  COMMENT "Generating ddsi2e ODL metadata"
)
add_custom_target(ospl_ddsi2e_odl_metadata DEPENDS ${OSPL_DDSI2_ODL_GENERATED_FILES})

set(OSPL_DDSI2E_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_fill_msg_qos.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_groupset.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_main.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_mtreader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_murmurhash3.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_osplbuiltin.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/q_osplser.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/ddsi_ser.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/ddsi_ssl.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/ddsi_tcp.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/ddsi_tran.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/ddsi_udp.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_addrset.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_bitset_inlines.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_bswap.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_bswap_inlines.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_config.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_ddsi_discovery.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_debmon.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_entity.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_ephash.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_gc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_init.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_lat_estim.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_lease.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_log.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_md5.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_misc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_nwif.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_pcap.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_plist.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_qosmatch.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_radmin.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_receive.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_security.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_servicelease.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_sockwaitset.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_thread_inlines.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_time.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_transmit.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_whc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_xevent.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/q_xmsg.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/sysdeps.c"
  "${OSPL_DDSI2_GENERATED_DIR}/q_osplserModule.c"
)

add_library(ddsi2e_lib SHARED ${OSPL_DDSI2E_SOURCES})
add_dependencies(ddsi2e_lib ospl_ddsi2e_odl_metadata)
target_compile_definitions(ddsi2e_lib PRIVATE
  OSPL_BUILD_DDSI2
  DDSI2E_OR_NOT2E
  DDSI_INCLUDE_NETWORK_PARTITIONS
  DDSI_INCLUDE_NETWORK_CHANNELS
  DDSI_INCLUDE_BANDWIDTH_LIMITING
  DDSI_INCLUDE_SSM
  MODEL_q_osplserModule_IMPLEMENTATION
)
target_include_directories(ddsi2e_lib PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_DDSI2_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/core"
)
target_link_libraries(ddsi2e_lib PRIVATE ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(ddsi2e_lib ddsi2e)

add_executable(ddsi2e_service "${CMAKE_SOURCE_DIR}/src/services/executables/ddsi2e/code/mainWrapper.c")
target_compile_definitions(ddsi2e_service PRIVATE DDSI2E_OR_NOT2E)
target_include_directories(ddsi2e_service PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_DDSI2_GENERATED_DIR}"
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
)
target_link_libraries(ddsi2e_service PRIVATE ddsi2e_lib ddskernel Threads::Threads dl m)
set_target_properties(ddsi2e_service PROPERTIES OUTPUT_NAME ddsi2e)
