set(OSPL_CMSOAP_GENERATED_DIR "${OSPL_GENERATED_DIR}/cmsoap")
set(OSPL_CMSOAP_GSOAP_FILES
  "${OSPL_CMSOAP_GENERATED_DIR}/soapC.c"
  "${OSPL_CMSOAP_GENERATED_DIR}/soapH.h"
  "${OSPL_CMSOAP_GENERATED_DIR}/soapServer.c"
  "${OSPL_CMSOAP_GENERATED_DIR}/soapStub.h"
)
add_custom_command(
  OUTPUT ${OSPL_CMSOAP_GSOAP_FILES}
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_CMSOAP_GENERATED_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_CMSOAP_GENERATED_DIR}"
          "${SOAPCPP2_EXECUTABLE}" -c "${CMAKE_CURRENT_SOURCE_DIR}/code/cms__soap.h"
  COMMAND "${CMAKE_COMMAND}" -E rename
          "${OSPL_CMSOAP_GENERATED_DIR}/soapC.c"
          "${OSPL_CMSOAP_GENERATED_DIR}/soapC.c.orig"
  COMMAND /usr/bin/perl -e
          "print qq(#ifndef __clang_analyzer__\\n); print while <>; print qq(#endif\\n);"
          "${OSPL_CMSOAP_GENERATED_DIR}/soapC.c.orig"
          > "${OSPL_CMSOAP_GENERATED_DIR}/soapC.c"
  DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/code/cms__soap.h"
  VERBATIM
  COMMENT "Generating cmsoap gSOAP sources"
)

set(OSPL_CMSOAP_STDSOAP2 "${OSPL_CMSOAP_GENERATED_DIR}/stdsoap2.c")
add_custom_command(
  OUTPUT "${OSPL_CMSOAP_STDSOAP2}"
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_CMSOAP_GENERATED_DIR}"
  COMMAND /usr/bin/perl -0pe
          "s/^soap_LONG642s/__soap_LONG642s/mg; s/^soap_s2LONG64/__soap_s2LONG64/mg; s/^soap_ULONG642s/__soap_ULONG642s/mg; s/^soap_s2ULONG64/__soap_s2ULONG64/mg; $_ = qq(#ifndef __clang_analyzer__\\n) . $_ . qq(#endif\\n);"
          "${GSOAP_STDSOAP2_SOURCE}"
          > "${OSPL_CMSOAP_STDSOAP2}"
  DEPENDS "${GSOAP_STDSOAP2_SOURCE}"
  VERBATIM
  COMMENT "Preparing gSOAP runtime source"
)

set(OSPL_CMSOAP_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cms_client.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cms_configuration.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cms_service.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cms_soap2.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cms_soapThread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cms_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmsoap.c"
  "${OSPL_CMSOAP_GENERATED_DIR}/soapC.c"
  "${OSPL_CMSOAP_GENERATED_DIR}/soapServer.c"
  "${OSPL_CMSOAP_STDSOAP2}"
)

add_library(cmsoap_lib SHARED ${OSPL_CMSOAP_SOURCES})
target_compile_definitions(cmsoap_lib PRIVATE OSPL_BUILD_CMSOAP WITH_FAST)
target_include_directories(cmsoap_lib PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_CMSOAP_GENERATED_DIR}"
  "${GSOAP_INCLUDE_DIR}"
  "${CMAKE_SOURCE_DIR}/src/api/cm/xml/code"
  "${CMAKE_SOURCE_DIR}/src/api/cm/xml/include"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(cmsoap_lib PRIVATE cmxml ddskernel ${OSPL_PLATFORM_LIBS})
ospl_apply_darwin_shared_library_properties(cmsoap_lib cmsoap)

add_executable(cmsoap_service "${CMAKE_SOURCE_DIR}/src/services/executables/cmsoap/code/mainWrapper.c")
target_include_directories(cmsoap_service PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(cmsoap_service PRIVATE cmsoap_lib cmxml ddskernel ${OSPL_PLATFORM_LIBS})
set_target_properties(cmsoap_service PROPERTIES OUTPUT_NAME cmsoap)
