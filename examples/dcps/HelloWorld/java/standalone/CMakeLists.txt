set(OSPL_HELLOWORLD_SAJ_GENERATED_DIR "${OSPL_GENERATED_DIR}/examples/HelloWorld/saj")
set(OSPL_HELLOWORLD_SAJ_IDL_DIR "${OSPL_HELLOWORLD_SAJ_GENERATED_DIR}/idl")
set(OSPL_HELLOWORLD_SAJ_CLASSES_DIR "${OSPL_HELLOWORLD_SAJ_GENERATED_DIR}/classes")
set(OSPL_HELLOWORLD_SAJ_SOURCES_FILE "${OSPL_HELLOWORLD_SAJ_GENERATED_DIR}/sources.txt")
set(OSPL_HELLOWORLD_SAJ_JAR "${CMAKE_BINARY_DIR}/HelloWorld_saj_subscriber.jar")
set(OSPL_HELLOWORLD_SAJ_IDL_STAMP "${OSPL_HELLOWORLD_SAJ_IDL_DIR}/.idlpp.stamp")

add_custom_command(
  OUTPUT "${OSPL_HELLOWORLD_SAJ_IDL_STAMP}"
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_HELLOWORLD_SAJ_IDL_DIR}"
  COMMAND "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${CMAKE_SOURCE_DIR}/etc/idlpp"
          "$<TARGET_FILE:idlpp>" -l java -S -I"${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl"
          -d "${OSPL_HELLOWORLD_SAJ_IDL_DIR}"
          "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl/HelloWorldData.idl"
  COMMAND "${CMAKE_COMMAND}" -E touch "${OSPL_HELLOWORLD_SAJ_IDL_STAMP}"
  DEPENDS idlpp "${CMAKE_SOURCE_DIR}/examples/dcps/HelloWorld/idl/HelloWorldData.idl"
  VERBATIM
  COMMENT "Generating HelloWorld standalone Java type support"
)

add_custom_command(
  OUTPUT "${OSPL_HELLOWORLD_SAJ_JAR}"
  COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_HELLOWORLD_SAJ_GENERATED_DIR}" "${OSPL_HELLOWORLD_SAJ_CLASSES_DIR}"
  COMMAND /usr/bin/find "${OSPL_HELLOWORLD_SAJ_IDL_DIR}" -name "*.java" -print > "${OSPL_HELLOWORLD_SAJ_SOURCES_FILE}"
  COMMAND "${CMAKE_COMMAND}" -E echo "${CMAKE_CURRENT_SOURCE_DIR}/HelloWorldDataSubscriber.java" >> "${OSPL_HELLOWORLD_SAJ_SOURCES_FILE}"
  COMMAND "${Java_JAVAC_EXECUTABLE}" -source 8 -target 8
          -classpath "${CMAKE_BINARY_DIR}/dcpssaj.jar"
          -d "${OSPL_HELLOWORLD_SAJ_CLASSES_DIR}"
          "@${OSPL_HELLOWORLD_SAJ_SOURCES_FILE}"
  COMMAND "${Java_JAR_EXECUTABLE}" cf "${OSPL_HELLOWORLD_SAJ_JAR}" -C "${OSPL_HELLOWORLD_SAJ_CLASSES_DIR}" .
  DEPENDS "${OSPL_HELLOWORLD_SAJ_IDL_STAMP}" dcpssaj_jar "${CMAKE_CURRENT_SOURCE_DIR}/HelloWorldDataSubscriber.java"
  VERBATIM
  COMMENT "Building HelloWorld standalone Java subscriber"
)

add_custom_target(HelloWorld_saj_subscriber ALL DEPENDS "${OSPL_HELLOWORLD_SAJ_JAR}")
