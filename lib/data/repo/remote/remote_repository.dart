


import 'package:http/http.dart';

import '../../../utils/widgets/api_result.dart';
import '../../models/relay/profile.dart';
import '../../models/relay/relay.dart';
import '../../models/relay/wifi.dart';
import 'package:dio/dio.dart' as dio;

abstract class RemoteRepository {

  // Future<ApiResult<AuthResponse>> authSingIn({required String email, required String password});
  // Future<ApiResult<AuthResponse>> authSingUp({required String email, required String password});


  // Future<ApiResult<List<Map<String,dynamic>>>> getMyDevices(String userId);

  Future<ApiResult<dio.Response>> addDevice(Profile profile,String userId);
  Future<ApiResult<dio.Response>> updateDevice(Profile profile,String userId);
  Future<ApiResult<dio.Response>> getDeviceConfigs();
  Future<ApiResult<dio.Response>> getDeviceConfig(String model);
  Future<ApiResult<dio.Response>> deleteDevice(String mac);
  // Future<ApiResult<List<Map<String,dynamic>>>> updateDevice(Profile profile);


  Future<ApiResult<Response>> setupDeviceWifi(Wifi netDevice,String model );
  // Future<ApiResult<Response>> getDeviceSSID();
  // Future<ApiResult<Response>> setupDeviceUid();
  // Future<ApiResult<Response>> setupComplete();


  //////////////////////////////////////////////////////////////
  Future<ApiResult<dio.Response>> userSingIn({required String phone, required String password});
  Future<ApiResult<dio.Response>> userSingUp({required String phone});
  Future<ApiResult<dio.Response>> verifySingUp({required String id, required String code});
  Future<ApiResult<dio.Response>> forgetPassword({required String phone});
  Future<ApiResult<dio.Response>> verifyForget({required String phone,required String code});
  Future<ApiResult<dio.Response>> verifyRegister({required String phone ,required String password});
  Future<ApiResult<dio.Response>> resetPassword({required String phone ,required String newPassword});

  Future<ApiResult<dio.Response>> getDevices(String userId);
  Future<ApiResult<dio.Response>> getSharedDevices(String phone);
  Future<ApiResult<dio.Response>> getDeviceShares(String phone);
  Future<ApiResult<dio.Response>> addDeviceShare(String phone,int deviceId , String owner);
  Future<ApiResult<dio.Response>> deleteDeviceShare(String phone);
  Future<ApiResult<dio.Response>> getDeviceLog(String mac,int startDate,int endDate, int limit , String sortOrder);



}