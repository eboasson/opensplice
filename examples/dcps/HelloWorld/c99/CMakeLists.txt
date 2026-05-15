set(OSPL_HELLOWORLD_C99_GENERATED_DIR "${OSPL_GENERATED_DIR}/examples/HelloWorld/c99")
set(OSPL_HELLOWORLD_C99_GENERATED_FILES
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldData.h"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataDcps.h"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataSacDcps.h"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataSplDcps.h"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataDcps.c"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataSacDcps.c"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataSplDcps.c"
)
add_custom_command(
  OUTPUT ${OSPL_HELLOWORLD_C99_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_HELLOWORLD_C99_GENERATED_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_HELLOWORLD_C99_GENERATED_DIR}"
          "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl" -N -l c99 -S
          "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl/HelloWorldData.idl"
  DEPENDS idlpp "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl/HelloWorldData.idl"
  VERBATIM
  COMMENT "Generating HelloWorld C99 type support"
)
add_custom_target(HelloWorld_c99_types_generated DEPENDS ${OSPL_HELLOWORLD_C99_GENERATED_FILES})

add_library(HelloWorld_c99_types STATIC
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataDcps.c"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataSacDcps.c"
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}/HelloWorldDataSplDcps.c"
)
add_dependencies(HelloWorld_c99_types HelloWorld_c99_types_generated)
target_include_directories(HelloWorld_c99_types PUBLIC
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_HELLOWORLD_C99_GENERATED_DIR}"
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_C99_GENERATED_DIR}"
  "${OSPL_SAC_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c99/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/include"
)
target_link_libraries(HelloWorld_c99_types PUBLIC dcpsc99 dcpssac ddskernel)

add_executable(HelloWorld_c99_publisher "${CMAKE_CURRENT_SOURCE_DIR}/publisher.c")
target_link_libraries(HelloWorld_c99_publisher PRIVATE HelloWorld_c99_types dcpsc99)
set_target_properties(HelloWorld_c99_publisher PROPERTIES OUTPUT_NAME HelloWorld_c99_publisher)

add_executable(HelloWorld_c99_subscriber "${CMAKE_CURRENT_SOURCE_DIR}/subscriber.c")
target_link_libraries(HelloWorld_c99_subscriber PRIVATE HelloWorld_c99_types dcpsc99)
set_target_properties(HelloWorld_c99_subscriber PROPERTIES OUTPUT_NAME HelloWorld_c99_subscriber)
