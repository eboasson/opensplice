set(OSPL_ODLPP_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_genc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_gencommon.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_gencs.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_odlparser.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_typenames.c"
)

ospl_flex_header(OSPL_ODLBASE_HEADER
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_odlbase.l"
  "c_odlbase_yy"
)
ospl_bison_source(OSPL_ODLBASE_SOURCE
  "${CMAKE_CURRENT_SOURCE_DIR}/code/c_odlbase.y"
)
set_source_files_properties("${OSPL_ODLBASE_SOURCE}" PROPERTIES OBJECT_DEPENDS "${OSPL_ODLBASE_HEADER}")
list(APPEND OSPL_ODLPP_SOURCES "${OSPL_ODLBASE_SOURCE}")

add_executable(odlpp ${OSPL_ODLPP_SOURCES})
target_include_directories(odlpp PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
)
target_link_libraries(odlpp PRIVATE ddshts ${OSPL_PLATFORM_LIBS})
