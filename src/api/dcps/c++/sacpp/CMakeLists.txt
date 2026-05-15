set(OSPL_SACPP_GENERATED_DIR "${OSPL_GENERATED_DIR}/sacpp")
set(OSPL_SACPP_TEMPLATE_DIR "${OSPL_GENERATED_DIR}/sacpp_templates")
set(OSPL_SACPP_TEMPLATE_LANGUAGE_DIR "${OSPL_SACPP_TEMPLATE_DIR}/SACPP")
set(OSPL_SACPP_GENERATED_DIR "${OSPL_SACPP_GENERATED_DIR}" PARENT_SCOPE)
set(OSPL_SACPP_TEMPLATE_DIR "${OSPL_SACPP_TEMPLATE_DIR}" PARENT_SCOPE)
set(OSPL_SACPP_IDL_FILES
  dds_builtinTopics
  dds_dcps_builtintopics
  dds_namedQosTypes
  dds_cdrBlob
)
set(OSPL_SACPP_GENERATED_SOURCES)
set(OSPL_SACPP_GENERATED_FILES)
foreach(idl_name IN LISTS OSPL_SACPP_IDL_FILES)
  list(APPEND OSPL_SACPP_GENERATED_SOURCES
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}.cpp"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps.cpp"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps_impl.cpp"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}SplDcps.cpp"
  )
  list(APPEND OSPL_SACPP_GENERATED_FILES
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}.h"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}.cpp"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps.h"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps.cpp"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps_impl.h"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps_impl.cpp"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}SplDcps.h"
    "${OSPL_SACPP_GENERATED_DIR}/${idl_name}SplDcps.cpp"
  )
  add_custom_command(
    OUTPUT
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}.h"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}.cpp"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps.h"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps.cpp"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps_impl.h"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}Dcps_impl.cpp"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}SplDcps.h"
      "${OSPL_SACPP_GENERATED_DIR}/${idl_name}SplDcps.cpp"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${OSPL_SACPP_GENERATED_DIR}"
    COMMAND "${CMAKE_COMMAND}" -E copy_directory
            "${CMAKE_SOURCE_DIR}/etc/idlpp/SACPP"
            "${OSPL_SACPP_TEMPLATE_LANGUAGE_DIR}"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different
            "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassSpecHeader"
            "${OSPL_SACPP_TEMPLATE_LANGUAGE_DIR}/corbaCxxClassSpecHeader"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different
            "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassBodyHeader"
            "${OSPL_SACPP_TEMPLATE_LANGUAGE_DIR}/corbaCxxClassBodyHeader"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different
            "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassSpec"
            "${OSPL_SACPP_TEMPLATE_LANGUAGE_DIR}/corbaCxxClassSpec"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different
            "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassBody"
            "${OSPL_SACPP_TEMPLATE_LANGUAGE_DIR}/corbaCxxClassBody"
    COMMAND "${CMAKE_COMMAND}" -E chdir "${OSPL_SACPP_GENERATED_DIR}"
            "${CMAKE_COMMAND}" -E env "OSPL_TMPL_PATH=${OSPL_SACPP_TEMPLATE_DIR}"
            "$<TARGET_FILE:idlpp>" -I "${CMAKE_SOURCE_DIR}/etc/idl" -N -l c++ -S
            "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
    DEPENDS
      idlpp
      "${CMAKE_SOURCE_DIR}/etc/idl/${idl_name}.idl"
      "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassSpecHeader"
      "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassBodyHeader"
      "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassSpec"
      "${CMAKE_SOURCE_DIR}/etc/idlpp/CCPP/orb_independent/corbaCxxClassBody"
    VERBATIM
    COMMENT "Generating ${idl_name} SACPP metadata"
  )
endforeach()
add_custom_target(ospl_sacpp_idl_metadata DEPENDS ${OSPL_SACPP_GENERATED_FILES})

set(OSPL_SACPP_SOURCES
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/CdrTypeSupport.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Condition.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Constants.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/ContentFilteredTopic.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/CppSuperClass.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/DataReader.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/DataReaderView.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/DataWriter.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Domain.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/DomainParticipant.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/DomainParticipantFactory.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Entity.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/ErrorInfo.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/FooCdrDataReader.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/FooCdrDataWriter.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/FooDataReader_impl.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/FooDataReaderView_impl.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/FooDataWriter_impl.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/GuardCondition.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/ListenerDispatcher.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/LoanRegistry.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/MiscUtils.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/MultiTopic.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/ObjSet.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/PolicyUtils.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Publisher.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/QosProvider.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/QosUtils.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/QueryCondition.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/ReadCondition.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/ReportUtils.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/SequenceUtils.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/StatusCondition.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/StatusUtils.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/StrObjMap.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Subscriber.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/Topic.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/TopicDescription.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/TypeSupport.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/TypeSupportMetaHolder.cpp"
  "${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/code/WaitSet.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/dds_dcps.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_DefaultValueRefCountBase.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_Exception.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_ExceptionInitializer.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_LocalObject.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_Object.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_SystemException.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_UserException.cpp"
  "${CMAKE_CURRENT_SOURCE_DIR}/code/sacpp_ValueBase.cpp"
)
list(APPEND OSPL_SACPP_SOURCES ${OSPL_SACPP_GENERATED_SOURCES})

add_library(dcpssacpp SHARED ${OSPL_SACPP_SOURCES})
add_dependencies(dcpssacpp ospl_sacpp_idl_metadata)
target_compile_definitions(dcpssacpp PRIVATE OSPL_BUILD_DCPSCPP)
target_include_directories(dcpssacpp PUBLIC
  "$<BUILD_INTERFACE:${OSPL_COMMON_INCLUDE_DIRS}>"
  "$<BUILD_INTERFACE:${OSPL_KERNEL_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${OSPL_SACPP_GENERATED_DIR}>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/configuration/config/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/kernel/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/kernel/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/user/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/code>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/common/include>"
  "$<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/src/api/dcps/c++/common/include>"
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  ${OSPL_INSTALL_COMMON_INCLUDE_DIRS}
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/kernel>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/generated/sacpp>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/configuration/config/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/kernel/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/user/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/code>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/common/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/c++/common/include>"
  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/opensplice/src/api/dcps/c++/sacpp/include>"
)
target_link_libraries(dcpssacpp PRIVATE ddskernel Threads::Threads dl m)
ospl_apply_darwin_shared_library_properties(dcpssacpp dcpssacpp)
