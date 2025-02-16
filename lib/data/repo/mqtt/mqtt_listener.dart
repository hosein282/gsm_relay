abstract class MqttListener{
  connect(String clientId);

  disconnect();

  arrivedMsg(String data, String event);
}