set(OSPL_HELLOWORLD_SACPP_GENERATED_DIR "${OSPL_GENERATED_DIR}/examples/HelloWorld/sacpp")
set(OSPL_HELLOWORLD_SACPP_GENERATED_FILES
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/ccpp_HelloWorldData.h"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldData.h"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldData.cpp"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataDcps.h"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataDcps.cpp"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataDcps_impl.h"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataDcps_impl.cpp"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataSplDcps.h"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataSplDcps.cpp"
)

add_custom_command(
  OUTPUT ${OSPL_HELLOWORLD_SACPP_GENERATED_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}"
          "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${OSPL_GENERATED_DIR}/sacpp_templates"
          "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl" -N -l c++ -S
          "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl/HelloWorldData.idl"
  DEPENDS idlpp ospl_sacpp_idl_metadata "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl/HelloWorldData.idl"
  VERBATIM
  COMMENT "Generating HelloWorld standalone C++ type support"
)
add_custom_target(HelloWorld_sacpp_types_generated DEPENDS ${OSPL_HELLOWORLD_SACPP_GENERATED_FILES})

add_library(HelloWorld_sacpp_types STATIC
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldData.cpp"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataDcps.cpp"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataDcps_impl.cpp"
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}/HelloWorldDataSplDcps.cpp"
)
add_dependencies(HelloWorld_sacpp_types HelloWorld_sacpp_types_generated)
target_include_directories(HelloWorld_sacpp_types PUBLIC
  "${OSPL_HELLOWORLD_SACPP_GENERATED_DIR}"
)
target_link_libraries(HelloWorld_sacpp_types PUBLIC dcpssacpp)

add_executable(HelloWorld_sacpp_subscriber "${CMAKE_CURRENT_SOURCE_DIR}/subscriber.cpp")
target_link_libraries(HelloWorld_sacpp_subscriber PRIVATE HelloWorld_sacpp_types dcpssacpp ddskernel)
set_target_properties(HelloWorld_sacpp_subscriber PROPERTIES OUTPUT_NAME HelloWorld_sacpp_subscriber)
