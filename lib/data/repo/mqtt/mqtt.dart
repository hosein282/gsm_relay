import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../../../main.dart';
import '../remote/api_constants.dart';

class MqttHelper {
  String? deviceTopic;
  Function(List<MqttReceivedMessage<MqttMessage>> event)? onMessage;
  Rx<MqttConnectionState>? mqttState;

  MqttHelper(this.deviceTopic, this.onMessage, this.mqttState) {
    connect(deviceTopic ?? "");
  }


  MqttClient client=
  // kIsWeb?

  // WebMqttClient("wss://${mqttUrl}/mqtt", clientId).createMqttClient("wss://${mqttUrl}/mqtt",clientId,443):
      MqttServerClient.withPort(mqttUrl, clientId, 1883);
  // MqttServerClient.withPort(mqttUrl, clientId, 1883);

  var pongCount = 0; // Pong counter
  var pingCount = 0;

  connect(String topic) async {
  if(kDebugMode)  print("mqtt server : $mqttUrl");
  if(kDebugMode)  print("client Id : $clientId");

    /// Set logging on if needed, defaults to off
    client.logging(on: false);

    /// Set the correct MQTT protocol for mosquito
    // client.secure = false;

    client.autoReconnect = false;

    client.resubscribeOnAutoReconnect = true;

    /// If you intend to use a keep alive you must set it here otherwise keep alive will be disabled.
    client.keepAlivePeriod = 20;

    /// The connection timeout period can be set if needed, the default is 5 seconds.
    client.connectTimeoutPeriod = 2000; // milliseconds

    /// Add the unsolicited disconnection callback
    client.onDisconnected = onDisconnected;

    /// Add the successful connection callback
    client.onConnected = onConnected;

    client.onSubscribed = onSubscribed;

    client.onAutoReconnect = onAutoReconnect;

    client.keepAlivePeriod = 60;

    final connMessage =
        MqttConnectMessage().authenticateAs('', '').withWillTopic('willtopic').withWillMessage('Will message').startClean().withWillQos(MqttQos.atLeastOnce);
    client.connectionMessage = connMessage;

    /// Connect the client, any errors here are communicated by raising of the appropriate exception. Note
    /// in some circumstances the broker will just disconnect us, see the spec about this, we however will
    /// never send malformed messages.
    try {
      await client.connect('application', 'JZ34cLM92`#D');
    } on NoConnectionException catch (e) {
      // Raised by the client when connection fails.
    if(kDebugMode)  print('EXAMPLE::client exception - $e');
      client.disconnect();
    } on SocketException catch (e) {
      // Raised by the socket layer
    if(kDebugMode)  print('EXAMPLE::socket exception - $e');
      client.disconnect();
    }

    /// Check we are connected
    if (client.connectionStatus!.state == MqttConnectionState.connected) {
      /// Ok, lets try a subscription
    if(kDebugMode)  print('EXAMPLE::Subscribing to the  $topic');
      // const topic = 'sub>D8:13:2A:7F:A2:29'; // Not a wildcard topic
      client.subscribe(topic ?? "", MqttQos.atLeastOnce);
      // To receive messages:
      mqttState?.value = client.connectionStatus!.state;
      client.updates!.listen(onMessage);

    if(kDebugMode)  print('EXAMPLE::Mosquitto client connected');
    } else {
      /// Use status here rather than state if you also want the broker return code.
    if(kDebugMode)  print('EXAMPLE::ERROR Mosquitto client connection failed - disconnecting, status is ${client.connectionStatus}');
      mqttState?.value = client.connectionStatus!.state;

      // client.disconnect();
      // exit(-1);
    }

    //
    // client.published!.listen((MqttPublishMessage message) {
    // if(kDebugMode)  print(
    //       'EXAMPLE::Published notification:: topic is ${message.variableHeader!.topicName}, with Qos ${message.header!.qos}');
    // });
  }

  Future<int> publishMqtt(String topic, String payload) async {
    /// Lets publish to our topic
    /// Use the payload builder rather than a raw buffer
    /// Our known topic to publish to
    switch (client.connectionStatus!.state) {
      case MqttConnectionState.disconnecting:
        return Future.value(-1);

      case MqttConnectionState.disconnected:
        await client.connect();
      case MqttConnectionState.connecting:
        return Future.value(-1);
      case MqttConnectionState.connected:
        try {
          final builder = MqttClientPayloadBuilder();
          builder.addString(payload);

          /// Publish it
        if(kDebugMode)  print('EXAMPLE::Publishing our $topic');
          return client.publishMessage(topic, MqttQos.exactlyOnce, builder.payload!);
        } catch (e) {
        if(kDebugMode)  print(e);
        }
      case MqttConnectionState.faulted:
        await client.connect();
        return Future.value(0);
    }
    return Future.value(0);
  }

  /// The subscribed callback
  void onSubscribed(String topic) {
  if(kDebugMode)  print('EXAMPLE::Subscription confirmed for topic $topic');
  }

  void onAutoReconnect() {
  if(kDebugMode)  print('EXAMPLE::onAutoReconnect');
  if(kDebugMode)  print('EXAMPLE::Subscribing to the  $deviceTopic');
    MqttSubscriptionStatus status = client.getSubscriptionsStatus(deviceTopic!);
  if(kDebugMode)  print(status);
    if (client.connectionStatus!.state == MqttConnectionState.connected && status != MqttSubscriptionStatus.active) {
      /// Ok, lets try a subscription
    if(kDebugMode)  print('EXAMPLE::Subscribing to the  $deviceTopic');
      // const topic = 'sub>D8:13:2A:7F:A2:29'; // Not a wildcard topic
      client.subscribe(deviceTopic ?? "", MqttQos.atLeastOnce);
      // To receive messages:
      mqttState?.value = client.connectionStatus!.state;
      client.updates!.listen(onMessage);

    if(kDebugMode)  print('EXAMPLE::Mosquitto client connected');
    }
  }

  /// The unsolicited disconnect callback
  void onDisconnected() async {
  if(kDebugMode)  print('EXAMPLE::OnDisconnected client callback - Client disconnection');
    if (client.connectionStatus!.disconnectionOrigin == MqttDisconnectionOrigin.solicited) {
    if(kDebugMode)  print('EXAMPLE::OnDisconnected callback is solicited, this is correct');
    } else {
      await client.connect();

    if(kDebugMode)  print('EXAMPLE::OnDisconnected callback is unsolicited or none, this is incorrect - exiting');
    }
    mqttState?.value = client.connectionStatus!.state;
  }

  /// The successful connect callback
  void onConnected() {
  if(kDebugMode)  print('EXAMPLE::Subscribing to the  $deviceTopic');
    mqttState?.value = client.connectionStatus!.state;
    // client.subscribe(deviceTopic ?? "", MqttQos.atLeastOnce);
  if(kDebugMode)  print('EXAMPLE::OnConnected client callback - Client connection was successful');
  }

  /// Pong callback
  void pong() {
  if(kDebugMode)  print('EXAMPLE::Ping response client callback invoked');
    pongCount++;
  if(kDebugMode)  print('EXAMPLE::Latency of this ping/pong cycle is ${client.lastCycleLatency} milliseconds');
  }

  /// Ping callback
  void ping() {
  if(kDebugMode)  print('EXAMPLE::Ping sent client callback invoked');
    pingCount++;
  }


}
@protected
MqttClient createMqttClient(String signedUrl, String clientId, int port) {
  final mqttServerClient = MqttServerClient.withPort(
      signedUrl, clientId, port,
      maxConnectionAttempts: 2);
  mqttServerClient.useWebSocket = true;
  mqttServerClient.secure = false;
  return mqttServerClient;
}