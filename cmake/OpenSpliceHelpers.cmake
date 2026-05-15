function(ospl_flex_header out_header lexer prefix)
  get_filename_component(stem "${lexer}" NAME_WE)
  set(header "${OSPL_GENERATED_DIR}/${stem}.h")
  add_custom_command(
    OUTPUT "${header}"
    COMMAND "${FLEX_EXECUTABLE}" -t "-P${prefix}" "${lexer}"
            | perl -np -e "s/\\berrno\\s*=\\s*(\\w+)/os_setErrno(\\1)/g; s/\\berrno\\b(?![\\.])/os_getErrno()/g;"
            > "${header}"
    DEPENDS "${lexer}"
    VERBATIM
    COMMENT "Generating ${stem}.h"
  )
  set(${out_header} "${header}" PARENT_SCOPE)
endfunction()

function(ospl_bison_source out_source parser)
  get_filename_component(stem "${parser}" NAME_WE)
  set(source "${OSPL_GENERATED_DIR}/${stem}.c")
  add_custom_command(
    OUTPUT "${source}"
    COMMAND "${BISON_EXECUTABLE}" "${parser}" -o "${source}"
    DEPENDS "${parser}"
    VERBATIM
    COMMENT "Generating ${stem}.c"
  )
  set(${out_source} "${source}" PARENT_SCOPE)
endfunction()

function(ospl_apply_darwin_shared_library_properties target output_name)
  set_target_properties(${target} PROPERTIES OUTPUT_NAME "${output_name}")
  if(APPLE)
    set_target_properties(${target} PROPERTIES
      INSTALL_NAME_DIR "@rpath"
      INSTALL_RPATH "@loader_path"
    )
  elseif(UNIX)
    set_target_properties(${target} PROPERTIES INSTALL_RPATH "$ORIGIN")
  endif()
endfunction()
