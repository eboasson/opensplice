set(OSPL_NWBRIDGE_GENERATED_DIR "${OSPL_GENERATED_DIR}/nwbridge")
set(OSPL_NWBRIDGE_ODL_GENERATED_FILES
  "${OSPL_NWBRIDGE_GENERATED_DIR}/_ospl_internal.c"
  "${OSPL_NWBRIDGE_GENERATED_DIR}/_ospl_internal.h"
  "${OSPL_NWBRIDGE_GENERATED_DIR}/NetworkingBridge.c"
  "${OSPL_NWBRIDGE_GENERATED_DIR}/NetworkingBridge.h"
)
add_custom_command(
  OUTPUT ${OSPL_NWBRIDGE_ODL_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_NWBRIDGE_GENERATED_DIR}"
  COMMAND /usr/bin/cpp -C
          "-I${CMAKE_SOURCE_DIR}"
          "-I${CMAKE_SOURCE_DIR}/src/abstraction/os/include"
          "${CMAKE_CURRENT_SOURCE_DIR}/code/NetworkingBridge.odl"
          "${OSPL_NWBRIDGE_GENERATED_DIR}/NetworkingBridge.pre.odl"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_NWBRIDGE_GENERATED_DIR}"
          "$<TARGET_FILE:odlpp>" "${OSPL_NWBRIDGE_GENERATED_DIR}/NetworkingBridge.pre.odl"
  DEPENDS odlpp "${CMAKE_CURRENT_SOURCE_DIR}/code/NetworkingBridge.odl"
  VERBATIM
  COMMENT "Generating nwbridge ODL metadata"
)
add_custom_target(ospl_nwbridge_odl_metadata DEPENDS ${OSPL_NWBRIDGE_ODL_GENERATED_FILES})

set(OSPL_NWBRIDGE_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb__util.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb_configuration.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb_log.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb_object.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb_service.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/nb_topic.c"
  "${OSPL_NWBRIDGE_GENERATED_DIR}/NetworkingBridge.c"
)

add_library(nwbridge_lib SHARED ${OSPL_NWBRIDGE_SOURCES})
add_dependencies(nwbridge_lib ospl_nwbridge_odl_metadata)
target_compile_definitions(nwbridge_lib PRIVATE
  OSPL_BUILD_NWBRIDGE_SERVICE
  MODEL_NetworkingBridge_IMPLEMENTATION
)
target_include_directories(nwbridge_lib PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_NWBRIDGE_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/configuration/parser/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(nwbridge_lib PRIVATE ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(nwbridge_lib nwbridge)

add_executable(nwbridge_service "${CMAKE_SOURCE_DIR}/src/services/executables/nwbridge/code/mainWrapper.c")
target_include_directories(nwbridge_service PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_NWBRIDGE_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(nwbridge_service PRIVATE nwbridge_lib ddskernel Threads::Threads dl m)
set_target_properties(nwbridge_service PROPERTIES OUTPUT_NAME nwbridge)
