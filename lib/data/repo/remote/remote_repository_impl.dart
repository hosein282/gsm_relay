import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:gsm_relay/data/repo/mqtt/mqtt.dart';
import 'package:http/http.dart' as http;
import 'package:crypto/crypto.dart';

import 'package:get/get_connect/http/src/exceptions/exceptions.dart';
import 'package:gsm_relay/data/constants/constants.dart';
import 'package:gsm_relay/data/models/relay/profile.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/repo/remote/remote_repository.dart';
import 'package:gsm_relay/utils/widgets/api_result.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wifi_iot/wifi_iot.dart';
import '../../../main.dart';
import '../../../utils/widgets/encrypt.dart';
import '../../../utils/widgets/network_exception.dart';
import '../../models/relay/wifi.dart';
import '../api/http.dart';
import 'api_constants.dart';

class RemoteRepositoryImpl implements RemoteRepository {
  final dio.Dio _dio = Get.find();

  // @override
  // Future<ApiResult<List<Map<String, dynamic>>>> getMyDevices(String userId) async {
  //   try {
  //     final res = await supabase.from('devices').select('*, relays(id,label,type,state,color,timer,output) , inputs(status)').eq('user_id', userId);
  //     return ApiResult<List<Map<String, dynamic>>>().success(res);
  //   } catch (e) {
  //     return ApiResult<List<Map<String, dynamic>>>().failure(HttpException(e.toString()));
  //   }
  // }

  @override
  Future<ApiResult<int>> updateRelay(Relay relay, String mac, int out) async {
    var data = {'mac': mac, "out": out, "state": relay.state};
    try {
      // final res = await MqttHelper().publishMqtt('action>$mac', data.toString());

      return ApiResult<int>().success(0);
    } catch (e) {
      return ApiResult<int>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<http.Response>> setupDeviceWifi(Wifi netDevice,String model) async {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);

    String baseurl1 = "http://192.168.4.1/sw";
    final body = {"ssid": netDevice.ssid, "password": netDevice.password, "m_server":mqttUrl,'model':model};
    String encoded = stringToBase64.encode(jsonEncode(body)); // dXNlcm5hbWU6cGFzc3dvcmQ=
    // print(encoded);

    final response = await Http().request(baseurl1, method: HttpMethod.post, body: encoded);
    if (response?.statusCode != 200) {
      return ApiResult<http.Response>().failure(NetworkExceptions.getDioException(response));
    }
    return ApiResult<http.Response>().success(response);
  }

  @override
  Future<ApiResult<dio.Response>> addDevice(Profile profile, String userId) async {
    var body = {"user_id": userId, "mac": profile.mac, "model": profile.model,'label' : profile.label,'phone' : profile.phone};
    try {
      final dio.Response response = await _dio.post(GET_DEVICES, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> updateDevice(Profile profile, String userId) async{
    var body = {"user_id": userId, "mac": profile.mac};
    try {
      final dio.Response response = await _dio.patch(UPDATE_DEVICE, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> getDevices(String userId) async {
    var q = {"user_id": userId};
    try {
      dio.Response response = await _dio.get(GET_DEVICES, queryParameters: q);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }


  @override
  Future<ApiResult<dio.Response>> userSingIn({required String phone, required String password}) async {
    var pass = md5.convert(utf8.encode(password)).toString();
    final body = {"phone": phone, "password": pass};
    try {
      final response = await _dio.post(SIGN_IN, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> userSingUp({required String phone}) async {
    final body = {"phone": phone};
    try {
      final response = await _dio.post(SIGN_UP, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> verifySingUp({required String id, required String code})async {

    final body = {"id": id, "code": code};
    try {
      final response = await _dio.post(VERIFY, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }



  @override
  Future<ApiResult<dio.Response>> forgetPassword({required String phone}) async{
    final body = {"phone": phone};
    try {
      final response = await _dio.post(FORGET, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> resetPassword({required String phone, required String newPassword}) async{
    var pass = md5.convert(utf8.encode(newPassword)).toString();
    final body = {"phone": phone, "newPassword": pass};
    try {
      final response = await _dio.post(RESET, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> verifyForget({required String phone, required String code}) async {
    final body = {"phone": phone, "code": code};
    try {
      final response = await _dio.post(VERIFY_FORGET, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> deleteDevice(String mac) async{
    final body = {"mac": mac};
    try {
      final response = await _dio.post(DEL_DEVICE, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> getDeviceConfigs() async{

    try {
      final response = await _dio.get(DEVICE_MODELS);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> getDeviceLog(String mac,String startDate,String endDate, int limit, String sortOrder)async {
    var query = {
      "mac" : mac,
      "startDate" : startDate , "endDate" :  endDate,"limit" : limit,"sortOrder" : sortOrder
    };
    try {
      dio.Response response = await _dio.get(DEVICE_LOG, queryParameters: query);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> getDeviceConfig(String model)async {
    var query = {
      "model" : model
    };
    try {
      dio.Response response = await _dio.get(DEVICE_CONFIG, queryParameters: query);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<dio.Response>> verifyRegister({required String phone, required String password}) async{
    var pass = md5.convert(utf8.encode(password)).toString();

    final body = {"phone": phone,"newPassword" : pass};
    try {
      final response = await _dio.post(VERIFY_REG, data: body);
      return ApiResult<dio.Response>().success(response);
    } catch (e) {
      return ApiResult<dio.Response>().failure(NetworkExceptions.getDioException(e));
    }
  }


}
