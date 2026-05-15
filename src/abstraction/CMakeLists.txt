set(OSPL_ABSTRACTION_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_abstract.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_atomics.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_cfg.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_cond.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_config.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_defs.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_diag.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_errno.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_heap.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_init.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_iterator.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_memMapFile.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_mutex.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_process.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_report.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_rwlock.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_semaphore.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_sha2.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_sharedmem.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_signal.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_stdlib.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_string.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_time.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_uniqueNodeId.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_uri.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_usrClock.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/code/os_utsname.c"
)

set(OSPL_ABSTRACTION_PLATFORM_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__cfg_weak.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__library.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__process.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__signalHandler.c"
)
if(OSPL_OS_DIR STREQUAL "linux")
  list(APPEND OSPL_ABSTRACTION_PLATFORM_SOURCES
    "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__linuxEntropyHook.c"
  )
elseif(OSPL_OS_DIR STREQUAL "win32")
  list(APPEND OSPL_ABSTRACTION_PLATFORM_SOURCES
    "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__debug.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__sync.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/os/${OSPL_OS_DIR}/code/os__win32EntropyHook.c"
  )
endif()
list(APPEND OSPL_ABSTRACTION_SOURCES ${OSPL_ABSTRACTION_PLATFORM_SOURCES})

add_library(os_abstraction_obj OBJECT ${OSPL_ABSTRACTION_SOURCES})
target_include_directories(os_abstraction_obj PUBLIC ${OSPL_COMMON_INCLUDE_DIRS})

set(OSPL_OS_NET_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/os-net/code/os_socket.c"
)

add_library(os_net_obj OBJECT ${OSPL_OS_NET_SOURCES})
target_include_directories(os_net_obj PUBLIC ${OSPL_COMMON_INCLUDE_DIRS})
