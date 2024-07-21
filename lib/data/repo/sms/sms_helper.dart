import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:telephony/telephony.dart';

import '../../models/relay/profile.dart';

abstract class SmsHelper {
  sendSms(String phone, String body);
  listenIncomingSms(MessageHandler onMessage);
}
