set(OSPL_SAJ_GENERATED_DIR "${OSPL_GENERATED_DIR}/saj")
set(OSPL_SAJ_IDL_DIR "${OSPL_SAJ_GENERATED_DIR}/idl")
set(OSPL_SAJ_CLASSES_DIR "${OSPL_SAJ_GENERATED_DIR}/classes")
set(OSPL_SAJ_JNI_DIR "${OSPL_SAJ_GENERATED_DIR}/jni")
set(OSPL_SAJ_JNI_COMPAT_DIR "${OSPL_SAJ_GENERATED_DIR}/jni_compat")
set(OSPL_SAJ_SOURCES_FILE "${OSPL_SAJ_GENERATED_DIR}/sources.txt")
set(OSPL_SAJ_JAR "${CMAKE_BINARY_DIR}/dcpssaj.jar")

set(OSPL_SAJ_IDL_FILES
  "${CMAKE_SOURCE_DIR}/etc/idl/dds_builtinTopics.idl"
  "${CMAKE_SOURCE_DIR}/etc/idl/dds_namedQosTypes.idl"
  "${CMAKE_SOURCE_DIR}/etc/idl/dds_IoTData.idl"
)

set(OSPL_SAJ_IDL_STAMP "${OSPL_SAJ_IDL_DIR}/.idlpp.stamp")

set(OSPL_SAJ_SOURCE_ROOTS
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/java/code"
  "${CMAKE_CURRENT_SOURCE_DIR}/code"
  "${OSPL_SAJ_IDL_DIR}"
)

add_custom_command(
  OUTPUT "${OSPL_SAJ_IDL_STAMP}"
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_SAJ_IDL_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -l java -S -I"${CMAKE_SOURCE_DIR}/etc"
          -d "${OSPL_SAJ_IDL_DIR}" "${CMAKE_SOURCE_DIR}/etc/idl/dds_builtinTopics.idl"
  COMMAND "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -l java -S -I"${CMAKE_SOURCE_DIR}/etc"
          -d "${OSPL_SAJ_IDL_DIR}" "${CMAKE_SOURCE_DIR}/etc/idl/dds_namedQosTypes.idl"
  COMMAND "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -l java -S -I"${CMAKE_SOURCE_DIR}/etc"
          -d "${OSPL_SAJ_IDL_DIR}" "${CMAKE_SOURCE_DIR}/etc/idl/dds_IoTData.idl"
  COMMAND "${CMAKE_COMMAND}" -E touch "${OSPL_SAJ_IDL_STAMP}"
  DEPENDS idlpp ${OSPL_SAJ_IDL_FILES}
  VERBATIM
  COMMENT "Generating standalone Java DCPS IDL support"
)

add_custom_command(
  OUTPUT "${OSPL_SAJ_JAR}"
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_SAJ_GENERATED_DIR}" "${OSPL_SAJ_CLASSES_DIR}" "${OSPL_SAJ_JNI_DIR}"
  COMMAND /usr/bin/find ${OSPL_SAJ_SOURCE_ROOTS} -name "*.java" -print > "${OSPL_SAJ_SOURCES_FILE}"
  COMMAND "${Java_JAVAC_EXECUTABLE}" -source 8 -target 8
          -h "${OSPL_SAJ_JNI_DIR}"
          -d "${OSPL_SAJ_CLASSES_DIR}"
          "@${OSPL_SAJ_SOURCES_FILE}"
  COMMAND "${Java_JAR_EXECUTABLE}" cf "${OSPL_SAJ_JAR}" -C "${OSPL_SAJ_CLASSES_DIR}" .
  DEPENDS "${OSPL_SAJ_IDL_STAMP}"
  VERBATIM
  COMMENT "Building standalone Java DCPS jar"
)
add_custom_target(dcpssaj_jar ALL DEPENDS "${OSPL_SAJ_JAR}")

set(OSPL_SAJ_JNI_COMPAT_STAMP "${OSPL_SAJ_JNI_COMPAT_DIR}/.wrappers.stamp")
add_custom_command(
  OUTPUT "${OSPL_SAJ_JNI_COMPAT_STAMP}"
  COMMAND "${CMAKE_COMMAND}" -D "JNI_DIR=${OSPL_SAJ_JNI_DIR}" -D "OUT_DIR=${OSPL_SAJ_JNI_COMPAT_DIR}"
          -P "${CMAKE_SOURCE_DIR}/cmake/GenerateSajJniWrappers.cmake"
  COMMAND "${CMAKE_COMMAND}" -E touch "${OSPL_SAJ_JNI_COMPAT_STAMP}"
  DEPENDS "${OSPL_SAJ_JAR}" "${CMAKE_SOURCE_DIR}/cmake/GenerateSajJniWrappers.cmake"
  VERBATIM
  COMMENT "Generating standalone Java DCPS JNI compatibility headers"
)
add_custom_target(dcpssaj_jni_headers DEPENDS "${OSPL_SAJ_JNI_COMPAT_STAMP}")

set(OSPL_SAJ_NATIVE_SOURCES
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_condition.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_copyCache.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_copyIn.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_copyOut.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_dataReader.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_dataReaderParDem.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_dataReaderView.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_dataWriter.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_domain.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_domainParticipant.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_domainParticipantFactory.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_entity.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_errorInfo.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_exception.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_fooDataReader.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_fooDataReaderView.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_fooDataWriter.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_guardCondition.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_initialisation.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_listenerDispatcher.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_object.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_publisher.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_qosProvider.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_qosUtils.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_queryCondition.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_readCondition.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_report.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_reportStack.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_statusCondition.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_subscriber.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_topic.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_utilities.c"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code/saj_waitSet.c"
)

add_library(dcpssaj SHARED ${OSPL_SAJ_NATIVE_SOURCES})
add_dependencies(dcpssaj dcpssaj_jni_headers dcpssaj_jar)
target_compile_definitions(dcpssaj PRIVATE OSPL_BUILD_DCPSSAJ)
target_include_directories(dcpssaj PRIVATE
  ${JNI_INCLUDE_DIRS}
  ${OSPL_COMMON_INCLUDE_DIRS}
  "${OSPL_KERNEL_GENERATED_DIR}"
  "${OSPL_IDL_GENERATED_DIR}"
  "${OSPL_SAC_GENERATED_DIR}"
  "${OSPL_C99_GENERATED_DIR}"
  "${OSPL_SAJ_JNI_DIR}"
  "${OSPL_SAJ_JNI_COMPAT_DIR}"
  "${CMAKE_SOURCE_DIR}/src/configuration/config/include"
  "${CMAKE_SOURCE_DIR}/src/kernel/code"
  "${CMAKE_SOURCE_DIR}/src/kernel/include"
  "${CMAKE_SOURCE_DIR}/src/user/code"
  "${CMAKE_SOURCE_DIR}/src/user/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/code"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/common/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/code"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/sac/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c99/code"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c99/include"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/code"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/java/common/c/include"
)
target_link_libraries(dcpssaj PRIVATE dcpsc99 dcpssac ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(dcpssaj dcpssaj)
