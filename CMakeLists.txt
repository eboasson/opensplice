cmake_minimum_required(VERSION 3.22)

project(OpenSpliceCore VERSION 6.9.210323 LANGUAGES C CXX)

option(OSPL_BUILD_DDSKERNEL "Build the ddskernel core library" ON)
option(OSPL_BUILD_CMSOAP "Build the cmsoap service when gSOAP is available" ON)
option(OSPL_BUILD_JAVA_SAJ "Build the standalone Java DCPS binding" ON)

if(WIN32)
  set(OSPL_DEFAULT_PLATFORM_OS "win32")
  set(OSPL_DEFAULT_PLATFORM_REV "")
elseif(APPLE)
  set(OSPL_DEFAULT_PLATFORM_OS "darwin")
  set(OSPL_DEFAULT_PLATFORM_REV "10")
elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux")
  set(OSPL_DEFAULT_PLATFORM_OS "linux")
  set(OSPL_DEFAULT_PLATFORM_REV "")
elseif(DEFINED OSPL_PLATFORM_OS)
  set(OSPL_DEFAULT_PLATFORM_OS "${OSPL_PLATFORM_OS}")
  set(OSPL_DEFAULT_PLATFORM_REV "${OSPL_PLATFORM_REV}")
else()
  message(FATAL_ERROR
    "Unsupported CMake host platform '${CMAKE_SYSTEM_NAME}'. "
    "Set OSPL_PLATFORM_OS and OSPL_PLATFORM_REV to an OpenSplice abstraction directory.")
endif()

set(OSPL_PLATFORM_OS "${OSPL_DEFAULT_PLATFORM_OS}" CACHE STRING "OpenSplice OS name used by the abstraction layer")
set(OSPL_PLATFORM_REV "${OSPL_DEFAULT_PLATFORM_REV}" CACHE STRING "OpenSplice OS revision suffix used by the abstraction layer")
set(OSPL_SPECIAL "DEBUG" CACHE STRING "OpenSplice environment flavour")
set(OSPL_VERSION "6.9.210323OSS" CACHE STRING "OpenSplice version token")

set(OSPL_OS_DIR "${OSPL_PLATFORM_OS}${OSPL_PLATFORM_REV}")
set(OSPL_GENERATED_DIR "${CMAKE_CURRENT_BINARY_DIR}/generated")
file(MAKE_DIRECTORY "${OSPL_GENERATED_DIR}")

set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")

find_package(BISON REQUIRED)
find_package(FLEX REQUIRED)
find_package(Threads REQUIRED)
find_package(Java COMPONENTS Development)
find_package(JNI)
find_program(SOAPCPP2_EXECUTABLE soapcpp2 HINTS "$ENV{GSOAPHOME}/bin")
find_path(GSOAP_INCLUDE_DIR stdsoap2.h HINTS "$ENV{GSOAPHOME}/include")
find_file(GSOAP_STDSOAP2_SOURCE stdsoap2.c HINTS "$ENV{GSOAPHOME}/include" "${GSOAP_INCLUDE_DIR}")
include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(OSPL_PLATFORM_COMPILE_DEFINITIONS
  OSPL_ENV_${OSPL_SPECIAL}
  DO_HOST_BY_NAME
  OSPL_BUILD_CORE
  OSPL_VERSION=${OSPL_VERSION}
)

set(OSPL_PLATFORM_LIBS)

if(WIN32)
  list(APPEND OSPL_PLATFORM_COMPILE_DEFINITIONS
    _WIN32_WINNT=0x0502
    _CRT_SECURE_NO_DEPRECATE
  )
  list(APPEND OSPL_PLATFORM_LIBS Threads::Threads ws2_32 iphlpapi advapi32)
elseif(UNIX)
  list(APPEND OSPL_PLATFORM_COMPILE_DEFINITIONS
    _GNU_SOURCE
    _XOPEN_SOURCE=500
    _POSIX_PTHREAD_SEMANTICS
    _REENTRANT
  )
  if(APPLE)
    list(APPEND OSPL_PLATFORM_COMPILE_DEFINITIONS
      _DARWIN_C_SOURCE
      FIX_FAULTY_ATTRIBUTE_NONNULL
    )
  else()
    list(APPEND OSPL_PLATFORM_COMPILE_DEFINITIONS OSPL_LINUX)
    list(APPEND OSPL_PLATFORM_LIBS Threads::Threads ${CMAKE_DL_LIBS} m)
    find_library(OSPL_RT_LIBRARY rt)
    if(OSPL_RT_LIBRARY)
      list(APPEND OSPL_PLATFORM_LIBS "${OSPL_RT_LIBRARY}")
    endif()
  endif()
endif()

add_compile_definitions(${OSPL_PLATFORM_COMPILE_DEFINITIONS})

if(MSVC)
  add_compile_options(/W3)
else()
  add_compile_options(
    -Wall
    -Wextra
    -Wno-deprecated-declarations
    -Wno-unused-parameter
    -Wno-missing-field-initializers
    -fno-strict-aliasing
  )
endif()

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(OpenSpliceHelpers)

set(OSPL_COMMON_INCLUDE_DIRS
  "${OSPL_GENERATED_DIR}"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction/os/${OSPL_OS_DIR}"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction/os/${OSPL_OS_DIR}/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction/os/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction/os-net/${OSPL_OS_DIR}"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction/os-net/${OSPL_OS_DIR}/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/abstraction/os-net/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/database/database/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/database/database/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/database/serialization/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/database/serialization/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/utilities/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/src/utilities/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/external/lzf/src"
  "${CMAKE_CURRENT_SOURCE_DIR}/external/snappy-c/src"
)

set(OSPL_INSTALL_COMMON_INCLUDE_DIRS
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/common/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/common/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/posix/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/posix/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/${OSPL_OS_DIR}/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/${OSPL_OS_DIR}/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os-net/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os-net/common/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os-net/${OSPL_OS_DIR}/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/database>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/serialization>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/utilities>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/external/lzf>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/external/snappy-c>"
)

add_subdirectory(src/abstraction)
add_subdirectory(src/utilities)
add_subdirectory(src/database)

add_library(ddshts SHARED
  $<TARGET_OBJECTS:os_abstraction_obj>
  $<TARGET_OBJECTS:os_net_obj>
  $<TARGET_OBJECTS:os_utilities_obj>
  $<TARGET_OBJECTS:os_database_obj>
  $<TARGET_OBJECTS:os_serialization_obj>
)
target_include_directories(ddshts PUBLIC ${OSPL_COMMON_INCLUDE_DIRS})
target_link_libraries(ddshts PRIVATE ${OSPL_PLATFORM_LIBS})
set_target_properties(ddshts PROPERTIES OUTPUT_NAME ddshts)
if(APPLE)
  set_target_properties(ddshts PROPERTIES INSTALL_NAME_DIR "@rpath")
endif()

add_subdirectory(src/database/odlpp)

if(OSPL_BUILD_DDSKERNEL)
  add_subdirectory(src/cpp)
  add_subdirectory(src/tools/idlpp)
  add_subdirectory(src/kernel)
  add_subdirectory(src/api/dcps/sac)
  add_subdirectory(src/api/dcps/c99)
  add_subdirectory(src/api/dcps/c++/sacpp)
  if(OSPL_BUILD_JAVA_SAJ AND Java_JAVAC_EXECUTABLE AND Java_JAR_EXECUTABLE AND JNI_FOUND)
    add_subdirectory(src/api/dcps/java/saj)
  elseif(OSPL_BUILD_JAVA_SAJ)
    message(STATUS "Skipping standalone Java binding: Java compiler/jar/JNI headers not found")
  endif()
  add_subdirectory(src/services/spliced)
  add_subdirectory(src/services/ddsi2e)
  add_subdirectory(src/services/durability)
  add_subdirectory(src/services/cmagent)
  add_subdirectory(src/services/nwbridge)
  if(OSPL_BUILD_CMSOAP AND SOAPCPP2_EXECUTABLE AND GSOAP_INCLUDE_DIR AND GSOAP_STDSOAP2_SOURCE)
    add_subdirectory(src/api/cm/xml)
    add_subdirectory(src/services/cmsoap)
  elseif(OSPL_BUILD_CMSOAP)
    message(STATUS "Skipping cmsoap: gSOAP soapcpp2/stdsoap2.h/stdsoap2.c not found")
  endif()
  add_subdirectory(examples/dcps/HelloWorld/c99)
  add_subdirectory(examples/dcps/HelloWorld/cpp/standalone)
  if(OSPL_BUILD_JAVA_SAJ AND TARGET dcpssaj_jar)
    add_subdirectory(examples/dcps/HelloWorld/java/standalone)
  endif()

  add_library(OpenSplice::kernel ALIAS ddskernel)
  add_library(OpenSplice::sac ALIAS dcpssac)
  add_library(OpenSplice::c99 ALIAS dcpsc99)
  add_library(OpenSplice::sacpp ALIAS dcpssacpp)
  add_executable(OpenSplice::idlpp ALIAS idlpp)
  if(TARGET dcpssaj)
    add_library(OpenSplice::saj ALIAS dcpssaj)
  endif()

  set_target_properties(ddskernel PROPERTIES EXPORT_NAME kernel)
  set_target_properties(dcpssac PROPERTIES EXPORT_NAME sac)
  set_target_properties(dcpsc99 PROPERTIES EXPORT_NAME c99)
  set_target_properties(dcpssacpp PROPERTIES EXPORT_NAME sacpp)
  set_target_properties(idlpp PROPERTIES EXPORT_NAME idlpp)
  if(TARGET dcpssaj)
    set_target_properties(dcpssaj PROPERTIES EXPORT_NAME saj)
  endif()

  set(OSPL_INSTALL_TARGETS ddskernel dcpssac dcpsc99 dcpssacpp idlpp)
  if(TARGET dcpssaj)
    list(APPEND OSPL_INSTALL_TARGETS dcpssaj)
  endif()

  install(TARGETS ${OSPL_INSTALL_TARGETS}
    EXPORT OpenSpliceTargets
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
  )
  install(TARGETS ddshts
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
  )
  set(OSPL_INSTALL_RUNTIME_TARGETS
    spliced_lib
    spliced_service
    ddsi2e_lib
    ddsi2e_service
    durability_lib
    durability_service
    cmagent_lib
    nwbridge_lib
    nwbridge_service
  )
  if(TARGET cmsoap_lib)
    list(APPEND OSPL_INSTALL_RUNTIME_TARGETS cmsoap_lib cmsoap_service)
  endif()
  install(TARGETS ${OSPL_INSTALL_RUNTIME_TARGETS}
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
  )

  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/common/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/common/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/common/code/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/common/code"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/posix/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/posix/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/posix/code/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/posix/code"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/${OSPL_OS_DIR}/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/${OSPL_OS_DIR}/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os/${OSPL_OS_DIR}/code/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os/${OSPL_OS_DIR}/code"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os-net/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os-net/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os-net/common/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os-net/common/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/abstraction/os-net/${OSPL_OS_DIR}/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/os-net/${OSPL_OS_DIR}/include"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/database/database/code/"
      "${CMAKE_SOURCE_DIR}/src/database/database/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/database"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/database/serialization/code/"
      "${CMAKE_SOURCE_DIR}/src/database/serialization/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/serialization"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/utilities/code/"
      "${CMAKE_SOURCE_DIR}/src/utilities/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/utilities"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/configuration/config/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/config"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/kernel/code/"
      "${CMAKE_SOURCE_DIR}/src/kernel/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/kernel"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/user/code/"
      "${CMAKE_SOURCE_DIR}/src/user/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/user"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code/"
      "${CMAKE_SOURCE_DIR}/src/api/dcps/common/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/dcps/common"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/code/"
      "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/dcps/sac"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY
      "${CMAKE_SOURCE_DIR}/src/api/dcps/c99/code/"
      "${CMAKE_SOURCE_DIR}/src/api/dcps/c99/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/dcps/c99"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/dcps/cpp/common"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/sacpp/include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/dcps/cpp/sacpp"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/external/lzf/src/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/external/lzf"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/external/snappy-c/src/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/external/snappy-c"
    FILES_MATCHING PATTERN "*.h"
  )
  install(FILES
      "${OSPL_GENERATED_DIR}/c_odlbase.h"
      "${OSPL_GENERATED_DIR}/idl_base.h"
      "${OSPL_GENERATED_DIR}/q_parser.h"
      "${OSPL_GENERATED_DIR}/v_parser.h"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated"
    OPTIONAL
  )
  install(DIRECTORY "${OSPL_GENERATED_DIR}/kernel/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/kernel"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${OSPL_GENERATED_DIR}/idl/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/idl"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${OSPL_GENERATED_DIR}/sac/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/sac"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${OSPL_GENERATED_DIR}/c99/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/c99"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${OSPL_GENERATED_DIR}/sacpp/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/sacpp"
    FILES_MATCHING PATTERN "*.h"
  )
  install(DIRECTORY "${CMAKE_SOURCE_DIR}/etc/idlpp/"
    DESTINATION "${CMAKE_INSTALL_DATADIR}/opensplice/idlpp"
  )

  write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/OpenSpliceConfigVersion.cmake"
    VERSION "${PROJECT_VERSION}"
    COMPATIBILITY SameMajorVersion
  )
  configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/OpenSpliceConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/OpenSpliceConfig.cmake"
    INSTALL_DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/OpenSplice"
  )
  install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/OpenSpliceConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/OpenSpliceConfigVersion.cmake"
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/OpenSpliceIdl.cmake"
    DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/OpenSplice"
  )
  install(EXPORT OpenSpliceTargets
    NAMESPACE OpenSplice::
    DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/OpenSplice"
  )
endif()
