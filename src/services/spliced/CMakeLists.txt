set(OSPL_SPLICED_GENERATED_DIR "${OSPL_GENERATED_DIR}/spliced")
set(OSPL_SPLICED_GENERATED_FILES
  "${OSPL_SPLICED_GENERATED_DIR}/dds_builtInTypes_register.c"
  "${OSPL_SPLICED_GENERATED_DIR}/dds_builtInTypes_register.h"
)
add_custom_command(
  OUTPUT ${OSPL_SPLICED_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_SPLICED_GENERATED_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_SPLICED_GENERATED_DIR}"
          "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -N -S -l c
          -m "TYPES=DDS::Time_t,DDS::Duration_t"
          "${CMAKE_SOURCE_DIR}/etc/idl/dds_builtInTypes.idl"
  DEPENDS idlpp "${CMAKE_SOURCE_DIR}/etc/idl/dds_builtInTypes.idl"
  VERBATIM
  COMMENT "Generating spliced builtin type registration"
)
add_custom_target(ospl_spliced_idl_metadata DEPENDS ${OSPL_SPLICED_GENERATED_FILES})

set(OSPL_SPLICED_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/s_configuration.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/s_gc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/s_kernelManager.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/s_report.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/s_shmMonitor.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/s_threadsMonitor.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/serviceMonitor.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/spliced.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sr_componentInfo.c"
)
list(APPEND OSPL_SPLICED_SOURCES "${OSPL_SPLICED_GENERATED_DIR}/dds_builtInTypes_register.c")

add_library(spliced_lib SHARED ${OSPL_SPLICED_SOURCES})
add_dependencies(spliced_lib ospl_spliced_idl_metadata)
target_compile_definitions(spliced_lib PRIVATE OSPL_BUILD_SPLICED)
target_include_directories(spliced_lib PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_SPLICED_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
)
target_link_libraries(spliced_lib PRIVATE ddskernel ${OSPL_PLATFORM_LIBS})
ospl_apply_darwin_shared_library_properties(spliced_lib spliced)

add_executable(spliced_service "${CMAKE_SOURCE_DIR}/src/services/executables/spliced/code/mainWrapper.c")
target_include_directories(spliced_service PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
)
target_link_libraries(spliced_service PRIVATE spliced_lib ddskernel ${OSPL_PLATFORM_LIBS})
set_target_properties(spliced_service PROPERTIES OUTPUT_NAME spliced)
