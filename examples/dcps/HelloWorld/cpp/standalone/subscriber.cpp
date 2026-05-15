#include "ccpp_HelloWorldData.h"
#include "ccpp_dds_dcps.h"

#include <chrono>
#include <cstdlib>
#include <iostream>
#include <string>
#include <thread>

static void check_status(DDS::ReturnCode_t status, const char *what)
{
    if (status != DDS::RETCODE_OK && status != DDS::RETCODE_NO_DATA) {
        std::cerr << what << " failed with DDS return code " << status << std::endl;
        std::exit(EXIT_FAILURE);
    }
}

static void check_handle(const void *handle, const char *what)
{
    if (handle == NULL) {
        std::cerr << what << " returned an invalid handle" << std::endl;
        std::exit(EXIT_FAILURE);
    }
}

int main()
{
    DDS::DomainParticipantFactory_var factory = DDS::DomainParticipantFactory::get_instance();
    check_handle(factory, "DomainParticipantFactory::get_instance");

    DDS::DomainParticipant_var participant =
        factory->create_participant(DDS::DOMAIN_ID_DEFAULT, PARTICIPANT_QOS_DEFAULT, NULL, DDS::STATUS_MASK_NONE);
    check_handle(participant, "create_participant");

    HelloWorldData::MsgTypeSupport_var type_support = new HelloWorldData::MsgTypeSupport();
    DDS::String_var type_name = type_support->get_type_name();
    check_status(type_support->register_type(participant, type_name), "register_type");

    DDS::TopicQos topic_qos;
    check_status(participant->get_default_topic_qos(topic_qos), "get_default_topic_qos");
    topic_qos.reliability.kind = DDS::RELIABLE_RELIABILITY_QOS;

    DDS::Topic_var topic =
        participant->create_topic("HelloWorldData_Msg", type_name, topic_qos, NULL, DDS::STATUS_MASK_NONE);
    check_handle(topic, "create_topic");

    DDS::Subscriber_var subscriber =
        participant->create_subscriber(SUBSCRIBER_QOS_DEFAULT, NULL, DDS::STATUS_MASK_NONE);
    check_handle(subscriber, "create_subscriber");

    DDS::DataReader_var reader =
        subscriber->create_datareader(topic, DATAREADER_QOS_USE_TOPIC_QOS, NULL, DDS::STATUS_MASK_NONE);
    check_handle(reader, "create_datareader");

    HelloWorldData::MsgDataReader_var hello_reader = HelloWorldData::MsgDataReader::_narrow(reader);
    check_handle(hello_reader, "MsgDataReader::_narrow");

    std::cout << "=== [SACPP Subscriber] Ready ..." << std::endl;

    bool received = false;
    for (int attempt = 0; attempt < 150 && !received; ++attempt) {
        HelloWorldData::MsgSeq messages;
        DDS::SampleInfoSeq infos;
        DDS::ReturnCode_t status = hello_reader->take(
            messages,
            infos,
            DDS::LENGTH_UNLIMITED,
            DDS::ANY_SAMPLE_STATE,
            DDS::ANY_VIEW_STATE,
            DDS::ANY_INSTANCE_STATE);
        check_status(status, "take");

        for (DDS::ULong i = 0; i < messages.length(); ++i) {
            if (infos[i].valid_data && std::string(messages[i].message) == "Hello World") {
                std::cout << "=== [SACPP Subscriber] message received :" << std::endl;
                std::cout << "    userID  : " << messages[i].userID << std::endl;
                std::cout << "    Message : \"" << messages[i].message << "\"" << std::endl;
                received = true;
            }
        }

        check_status(hello_reader->return_loan(messages, infos), "return_loan");
        std::this_thread::sleep_for(std::chrono::milliseconds(200));
    }

    check_status(subscriber->delete_datareader(reader), "delete_datareader");
    check_status(participant->delete_subscriber(subscriber), "delete_subscriber");
    check_status(participant->delete_topic(topic), "delete_topic");
    check_status(factory->delete_participant(participant), "delete_participant");

    return received ? EXIT_SUCCESS : EXIT_FAILURE;
}
