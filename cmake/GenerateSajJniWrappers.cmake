set(_saj_jni_wrappers
  "Condition:org_opensplice_dds_dcps_ConditionImpl.h"
  "DataReader:org_opensplice_dds_dcps_DataReaderImpl.h"
  "DataReaderView:org_opensplice_dds_dcps_DataReaderViewImpl.h"
  "DataWriter:org_opensplice_dds_dcps_DataWriterImpl.h"
  "Domain:org_opensplice_dds_dcps_DomainImpl.h"
  "DomainParticipant:org_opensplice_dds_dcps_DomainParticipantImpl.h"
  "DomainParticipantFactory:org_opensplice_dds_dcps_DomainParticipantFactoryImpl.h"
  "Entity:org_opensplice_dds_dcps_EntityImpl.h"
  "ErrorInfo:org_opensplice_dds_dcps_ErrorInfoImpl.h"
  "FooDataReader:org_opensplice_dds_dcps_FooDataReaderImpl.h"
  "FooDataReaderView:org_opensplice_dds_dcps_FooDataReaderViewImpl.h"
  "FooDataWriter:org_opensplice_dds_dcps_FooDataWriterImpl.h"
  "GuardCondition:"
  "ListenerDispatcher:org_opensplice_dds_dcps_ListenerDispatcher.h"
  "Object:org_opensplice_dds_dcps_ObjectImpl.h"
  "Publisher:org_opensplice_dds_dcps_PublisherImpl.h"
  "QosProvider:DDS_QosProvider.h"
  "QueryCondition:org_opensplice_dds_dcps_QueryConditionImpl.h"
  "ReadCondition:org_opensplice_dds_dcps_ReadConditionImpl.h"
  "ReportStack:org_opensplice_dds_dcps_ReportStack.h"
  "StatusCondition:org_opensplice_dds_dcps_StatusConditionImpl.h"
  "Subscriber:org_opensplice_dds_dcps_SubscriberImpl.h"
  "Topic:org_opensplice_dds_dcps_TopicImpl.h"
  "WaitSet:org_opensplice_dds_dcps_WaitSetImpl.h"
)

file(MAKE_DIRECTORY "${OUT_DIR}")
foreach(_entry IN LISTS _saj_jni_wrappers)
  string(REPLACE ":" ";" _parts "${_entry}")
  list(GET _parts 0 _name)
  list(LENGTH _parts _part_count)
  if(_part_count GREATER 1)
    list(GET _parts 1 _generated_header)
  else()
    set(_generated_header "")
  endif()

  set(_wrapper "${OUT_DIR}/saj_${_name}.h")
  string(TOUPPER "SAJ_${_name}_H" _guard)
  string(REGEX REPLACE "[^A-Z0-9_]" "_" _guard "${_guard}")

  if(_generated_header AND EXISTS "${JNI_DIR}/${_generated_header}")
    file(WRITE "${_wrapper}"
      "#ifndef ${_guard}\n"
      "#define ${_guard}\n"
      "#include \"${_generated_header}\"\n"
      "#endif\n")
  else()
    file(WRITE "${_wrapper}"
      "#ifndef ${_guard}\n"
      "#define ${_guard}\n"
      "#include <jni.h>\n"
      "#endif\n")
  endif()
endforeach()
