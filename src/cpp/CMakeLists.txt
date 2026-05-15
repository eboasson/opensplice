set(OSPL_CPP_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/accum.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/at.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/autodef.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/copyof.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/debug.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/define.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dump.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/error.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/eval.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/expand.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/expr.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/if.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/include.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/io.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/is.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/line.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/pragma.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/predefs.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/preprocess.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/set.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sharp.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/symtbl.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/unctrl.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/undef.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/while.c"
)

add_library(dds_cpp STATIC ${OSPL_CPP_SOURCES})
target_compile_definitions(dds_cpp PRIVATE OSPL_BUILD_CPP)
target_include_directories(dds_cpp PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
