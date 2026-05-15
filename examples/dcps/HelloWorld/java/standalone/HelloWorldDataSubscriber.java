import DDS.ANY_INSTANCE_STATE;
import DDS.ANY_SAMPLE_STATE;
import DDS.ANY_VIEW_STATE;
import DDS.DATAREADER_QOS_USE_TOPIC_QOS;
import DDS.DOMAIN_ID_DEFAULT;
import DDS.DomainParticipant;
import DDS.DomainParticipantFactory;
import DDS.LENGTH_UNLIMITED;
import DDS.PARTICIPANT_QOS_DEFAULT;
import DDS.RETCODE_NO_DATA;
import DDS.RETCODE_OK;
import DDS.STATUS_MASK_NONE;
import DDS.SampleInfoSeqHolder;
import DDS.Subscriber;
import DDS.SUBSCRIBER_QOS_DEFAULT;
import DDS.Topic;
import DDS.TopicQosHolder;
import DDS.ReliabilityQosPolicyKind;
import HelloWorldData.MsgDataReader;
import HelloWorldData.MsgDataReaderHelper;
import HelloWorldData.MsgSeqHolder;
import HelloWorldData.MsgTypeSupport;

public class HelloWorldDataSubscriber {
    private static void checkStatus(int status, String what) {
        if (status != RETCODE_OK.value && status != RETCODE_NO_DATA.value) {
            throw new RuntimeException(what + " failed with DDS return code " + status);
        }
    }

    private static void checkHandle(Object handle, String what) {
        if (handle == null) {
            throw new RuntimeException(what + " returned an invalid handle");
        }
    }

    public static void main(String[] args) throws Exception {
        DomainParticipantFactory factory = DomainParticipantFactory.get_instance();
        checkHandle(factory, "DomainParticipantFactory.get_instance");

        DomainParticipant participant = factory.create_participant(
            DOMAIN_ID_DEFAULT.value,
            PARTICIPANT_QOS_DEFAULT.value,
            null,
            STATUS_MASK_NONE.value);
        checkHandle(participant, "create_participant");

        MsgTypeSupport typeSupport = new MsgTypeSupport();
        String typeName = typeSupport.get_type_name();
        checkStatus(typeSupport.register_type(participant, typeName), "register_type");

        TopicQosHolder topicQos = new TopicQosHolder();
        checkStatus(participant.get_default_topic_qos(topicQos), "get_default_topic_qos");
        topicQos.value.reliability.kind = ReliabilityQosPolicyKind.RELIABLE_RELIABILITY_QOS;

        Topic topic = participant.create_topic(
            "HelloWorldData_Msg",
            typeName,
            topicQos.value,
            null,
            STATUS_MASK_NONE.value);
        checkHandle(topic, "create_topic");

        Subscriber subscriber = participant.create_subscriber(
            SUBSCRIBER_QOS_DEFAULT.value,
            null,
            STATUS_MASK_NONE.value);
        checkHandle(subscriber, "create_subscriber");

        MsgDataReader reader = MsgDataReaderHelper.narrow(subscriber.create_datareader(
            topic,
            DATAREADER_QOS_USE_TOPIC_QOS.value,
            null,
            STATUS_MASK_NONE.value));
        checkHandle(reader, "create_datareader");

        System.out.println("=== [SAJ Subscriber] Ready ...");

        boolean received = false;
        MsgSeqHolder messages = new MsgSeqHolder();
        SampleInfoSeqHolder infos = new SampleInfoSeqHolder();
        for (int attempt = 0; attempt < 150 && !received; attempt++) {
            checkStatus(reader.take(
                messages,
                infos,
                LENGTH_UNLIMITED.value,
                ANY_SAMPLE_STATE.value,
                ANY_VIEW_STATE.value,
                ANY_INSTANCE_STATE.value), "take");

            for (int i = 0; messages.value != null && i < messages.value.length; i++) {
                if (infos.value[i].valid_data && "Hello World".equals(messages.value[i].message)) {
                    System.out.println("=== [SAJ Subscriber] message received :");
                    System.out.println("    userID  : " + messages.value[i].userID);
                    System.out.println("    Message : \"" + messages.value[i].message + "\"");
                    received = true;
                }
            }

            checkStatus(reader.return_loan(messages, infos), "return_loan");
            Thread.sleep(200);
        }

        checkStatus(subscriber.delete_datareader(reader), "delete_datareader");
        checkStatus(participant.delete_subscriber(subscriber), "delete_subscriber");
        checkStatus(participant.delete_topic(topic), "delete_topic");
        checkStatus(factory.delete_participant(participant), "delete_participant");

        if (!received) {
            throw new RuntimeException("No Hello World sample received");
        }
    }
}
