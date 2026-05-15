set(OSPL_DATABASE_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_base.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_clone.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_collection.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_field.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_iterator.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_laptime.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_metabase.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_metafactory.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_misc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_mmbase.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_mmheap.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_querybase.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_refcheck.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_scope.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_stringSupport.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_sync.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_time.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/c_typebase.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/q_expr.c"
)

ospl_flex_header(OSPL_Q_PARSER_HEADER
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/q_parser.l"
  "q_parser_"
)
ospl_bison_source(OSPL_Q_PARSER_SOURCE
  "${CMAKE_CURRENT_SOURCE_DIR}/database/code/q_parser.y"
)
set_source_files_properties("${OSPL_Q_PARSER_SOURCE}" PROPERTIES OBJECT_DEPENDS "${OSPL_Q_PARSER_HEADER}")
list(APPEND OSPL_DATABASE_SOURCES "${OSPL_Q_PARSER_SOURCE}")

add_library(os_database_obj OBJECT ${OSPL_DATABASE_SOURCES})
target_include_directories(os_database_obj PUBLIC ${OSPL_COMMON_INCLUDE_DIRS})

set(OSPL_SERIALIZATION_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_cdr.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_contextItem.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_deepwalk.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_deepwalkMeta.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_errorReport.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_list.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_misc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_randomizer.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_serializer.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_serializerBigE.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_serializerXML.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_serializerXMLMetadata.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_serializerXMLTypeinfo.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_string.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_stringsXML.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_typeInfoParser.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_xmlNode.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/serialization/code/sd_xmlParser.c"
)

add_library(os_serialization_obj OBJECT ${OSPL_SERIALIZATION_SOURCES})
target_include_directories(os_serialization_obj PUBLIC ${OSPL_COMMON_INCLUDE_DIRS})
