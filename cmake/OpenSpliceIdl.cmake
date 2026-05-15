function(opensplice_idl_generate)
  set(one_value_args TARGET LANGUAGE OUTPUT_DIR)
  set(multi_value_args IDL INCLUDE_DIRS)
  cmake_parse_arguments(OSPL_IDL "" "${one_value_args}" "${multi_value_args}" ${ARGN})

  if(NOT OSPL_IDL_TARGET)
    message(FATAL_ERROR "opensplice_idl_generate requires TARGET")
  endif()
  if(NOT OSPL_IDL_LANGUAGE)
    message(FATAL_ERROR "opensplice_idl_generate requires LANGUAGE")
  endif()
  if(NOT OSPL_IDL_IDL)
    message(FATAL_ERROR "opensplice_idl_generate requires at least one IDL file")
  endif()
  if(TARGET "${OSPL_IDL_TARGET}")
    message(FATAL_ERROR "opensplice_idl_generate target already exists: ${OSPL_IDL_TARGET}")
  endif()
  if(NOT OpenSplice_IDLPP_TEMPLATE_DIR)
    message(FATAL_ERROR "OpenSplice_IDLPP_TEMPLATE_DIR is not set")
  endif()

  string(TOLOWER "${OSPL_IDL_LANGUAGE}" _ospl_idl_language)
  if(_ospl_idl_language STREQUAL "c99")
    set(_ospl_idlpp_language c99)
    set(_ospl_link_targets OpenSplice::c99 OpenSplice::sac OpenSplice::kernel)
    set(_ospl_suffixes
      ".h"
      "Dcps.h"
      "SacDcps.h"
      "SplDcps.h"
      "Dcps.c"
      "SacDcps.c"
      "SplDcps.c"
    )
    set(_ospl_source_suffixes "Dcps.c" "SacDcps.c" "SplDcps.c")
  elseif(_ospl_idl_language STREQUAL "c" OR _ospl_idl_language STREQUAL "sac")
    set(_ospl_idlpp_language c)
    set(_ospl_link_targets OpenSplice::sac OpenSplice::kernel)
    set(_ospl_suffixes
      ".h"
      "Dcps.h"
      "SacDcps.h"
      "SplDcps.h"
      "Dcps.c"
      "SacDcps.c"
      "SplDcps.c"
    )
    set(_ospl_source_suffixes "Dcps.c" "SacDcps.c" "SplDcps.c")
  elseif(_ospl_idl_language STREQUAL "c++" OR _ospl_idl_language STREQUAL "cxx" OR _ospl_idl_language STREQUAL "sacpp")
    set(_ospl_idlpp_language c++)
    set(_ospl_link_targets OpenSplice::sacpp OpenSplice::kernel)
    set(_ospl_suffixes
      ".h"
      "Dcps.h"
      "Dcps_impl.h"
      "SplDcps.h"
      ".cpp"
      "Dcps.cpp"
      "Dcps_impl.cpp"
      "SplDcps.cpp"
      "ccpp_.h"
    )
    set(_ospl_source_suffixes ".cpp" "Dcps.cpp" "Dcps_impl.cpp" "SplDcps.cpp")
  else()
    message(FATAL_ERROR "Unsupported OpenSplice IDL language: ${OSPL_IDL_LANGUAGE}")
  endif()

  if(OSPL_IDL_OUTPUT_DIR)
    set(_ospl_output_dir "${OSPL_IDL_OUTPUT_DIR}")
  else()
    set(_ospl_output_dir "${CMAKE_CURRENT_BINARY_DIR}/${OSPL_IDL_TARGET}_generated")
  endif()

  set(_ospl_include_args)
  foreach(_ospl_include_dir IN LISTS OSPL_IDL_INCLUDE_DIRS)
    list(APPEND _ospl_include_args -I "${_ospl_include_dir}")
  endforeach()

  set(_ospl_generated_files)
  set(_ospl_generated_sources)
  foreach(_ospl_idl IN LISTS OSPL_IDL_IDL)
    get_filename_component(_ospl_idl_abs "${_ospl_idl}" ABSOLUTE BASE_DIR "${CMAKE_CURRENT_SOURCE_DIR}")
    get_filename_component(_ospl_idl_dir "${_ospl_idl_abs}" DIRECTORY)
    get_filename_component(_ospl_idl_name "${_ospl_idl_abs}" NAME_WE)

    set(_ospl_idl_outputs)
    foreach(_ospl_suffix IN LISTS _ospl_suffixes)
      if(_ospl_suffix STREQUAL "ccpp_.h")
        list(APPEND _ospl_idl_outputs "${_ospl_output_dir}/ccpp_${_ospl_idl_name}.h")
      else()
        list(APPEND _ospl_idl_outputs "${_ospl_output_dir}/${_ospl_idl_name}${_ospl_suffix}")
      endif()
    endforeach()
    list(APPEND _ospl_generated_files ${_ospl_idl_outputs})

    foreach(_ospl_suffix IN LISTS _ospl_source_suffixes)
      list(APPEND _ospl_generated_sources "${_ospl_output_dir}/${_ospl_idl_name}${_ospl_suffix}")
    endforeach()

    add_custom_command(
      OUTPUT ${_ospl_idl_outputs}
      COMMAND "${CMAKE_COMMAND}" -E make_directory "${_ospl_output_dir}"
      COMMAND "${CMAKE_COMMAND}" -E chdir "${_ospl_output_dir}"
              "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${OpenSplice_IDLPP_TEMPLATE_DIR}"
              "$<TARGET_FILE:OpenSplice::idlpp>" ${_ospl_include_args} -I "${_ospl_idl_dir}" -N -l "${_ospl_idlpp_language}" -S
              "${_ospl_idl_abs}"
      DEPENDS "${_ospl_idl_abs}"
      VERBATIM
      COMMENT "Generating OpenSplice ${OSPL_IDL_LANGUAGE} type support for ${_ospl_idl_name}.idl"
    )
  endforeach()

  add_library("${OSPL_IDL_TARGET}" STATIC ${_ospl_generated_sources})
  target_include_directories("${OSPL_IDL_TARGET}" PUBLIC "${_ospl_output_dir}")
  target_link_libraries("${OSPL_IDL_TARGET}" PUBLIC ${_ospl_link_targets})
  set_target_properties("${OSPL_IDL_TARGET}" PROPERTIES
    OPEN_SPLICE_IDL_GENERATED_FILES "${_ospl_generated_files}"
  )
endfunction()
