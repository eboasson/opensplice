set(OSPL_UTILITIES_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_avl.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_collection.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_compressor.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_crc.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_entryPoint.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_expand_envvars.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_fibheap.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_hex.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_hopscotch.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_md5.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_result.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_snappy.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_stack.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_thread.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_thread_pool.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_tmplExp.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_trace.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_wrapper_lzf.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_wrapper_snappy.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_wrapper_zlib.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/ut_xmlparser.c"
)

add_library(os_utilities_obj OBJECT ${OSPL_UTILITIES_SOURCES})
target_include_directories(os_utilities_obj PUBLIC ${OSPL_COMMON_INCLUDE_DIRS})
