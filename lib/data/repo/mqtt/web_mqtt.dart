// import 'package:mqtt_client/mqtt_browser_client.dart';
// import 'package:mqtt_client/mqtt_client.dart';
//
// class WebMqttClient extends MqttBrowserClient  {
//   WebMqttClient(super.server, super.clientIdentifier);
//
// @override
//   MqttClient createMqttClient(
//       String signedUrl, String clientId, int port) {
//     var mqttBrowserClient = MqttBrowserClient.withPort(
//         signedUrl, clientId, port,
//         maxConnectionAttempts: 3);
//
//     return mqttBrowserClient;
//   }
// }