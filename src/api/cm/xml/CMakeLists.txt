set(OSPL_CMXML_SOURCES
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_dataReader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_domain.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_entity.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_factory.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_groupqueue.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_networkReader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_participant.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_publisher.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_query.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_reader.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_readerSnapshot.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_service.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_serviceState.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_snapshot.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_storage.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_subscriber.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_topic.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_waitset.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_writer.c"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/cmx_writerSnapshot.c"
)

add_library(cmxml SHARED ${OSPL_CMXML_SOURCES})
target_compile_definitions(cmxml PRIVATE OSPL_BUILD_CMXML)
target_include_directories(cmxml PRIVATE
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/include"
)
target_link_libraries(cmxml PRIVATE ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(cmxml cmxml)
