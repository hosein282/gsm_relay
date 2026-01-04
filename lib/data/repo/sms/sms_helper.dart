import 'package:another_telephony/telephony.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';

import '../../models/relay/profile.dart';

abstract class SmsHelper {
  sendSms(String phone, String body);
  listenIncomingSms(MessageHandler onMessage);
}
