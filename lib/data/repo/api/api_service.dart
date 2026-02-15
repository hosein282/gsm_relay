import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

import '../../../utils/widgets/api_result.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

import '../../../utils/widgets/network_exception.dart';
import '../../models/campaign/campaign.dart';
import '../../models/campaign/campaigns.dart';
import '../../models/payment/payment.dart';
import '../../models/user/user.dart';
import '../remote/api_constants.dart';

class ApiService {
  final Dio _dio = Get.find();


  Future<ApiResult<User>> userSingIn({required String phone, required String password}) async {
    var pass = md5.convert(utf8.encode(password)).toString();
    final body = {"phone": phone, "password": pass};
    try {
      final response = await _dio.post(SIGN_IN, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }

  Future<ApiResult<User>> userSingUp({required String phone}) async {
    final body = {"phone": phone};
    try {
      final response = await _dio.post(SIGN_UP, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }

  
  Future<ApiResult<User>> verifySingUp({required String phone, required String code})async {

    final body = {"phone": phone, "code": code};
    try {
      final response = await _dio.post(VERIFY, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }



  
  Future<ApiResult<User>> forgetPassword({required String phone}) async{
    final body = {"phone": phone};
    try {
      final response = await _dio.post(FORGET, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }

  
  Future<ApiResult<User>> resetPassword({required String phone, required String newPassword,required String token}) async{
    var pass = md5.convert(utf8.encode(newPassword)).toString();
    final body = {"phone": phone, "newPassword": pass,"token" : token};
    try {
      final response = await _dio.post(RESET, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }

  
  Future<ApiResult<User>> verifyForget({ required String code,required String userId}) async {
    final body = {"code": code,"userId": userId};
    try {
      final response = await _dio.post(VERIFY_FORGET, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }

  Future<ApiResult<User>> updateProfile({required String id, required User user}) async{


var data = {"id" : id , "user" : user.toJson()};
    try {
      final response = await _dio.patch(PATCH_PROFILE, data: data);
      return ApiResult<User>().success(User.fromJson(response.data["user"]));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }
  
  Future<ApiResult<User>> deleteDevice(String mac) async{
    final body = {"mac": mac};
    try {
      final response = await _dio.post(DEL_DEVICE, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }



  
  Future<ApiResult<User>> verifyRegister({required String phone, required String password}) async{
    var pass = md5.convert(utf8.encode(password)).toString();

    final body = {"phone": phone,"newPassword" : pass};
    try {
      final response = await _dio.post(SET_PASS, data: body);
      return ApiResult<User>().success(User.fromJson(response.data));
    } catch (e) {
      return ApiResult<User>().failure(NetworkExceptions.getDioException(e));
    }
  }

  
  Future<ApiResult<Payment>> requestPayment({required Payment payment})async {

    try {
      final response = await _dio.post(CREATE_PAYMENT, data: payment);
      return ApiResult<Payment>().success(Payment.fromJson(response.data));
    } catch (e) {
      return ApiResult<Payment>().failure(NetworkExceptions.getDioException(e));
    }
  }

  
  Future<ApiResult<Campaigns>> getActiveCampaigns() async{
    try {
      final response = await _dio.get(CAMPAIGNS);
      return ApiResult<Campaigns>().success(Campaigns.fromJson(response.data));
    } catch (e) {
      return ApiResult<Campaigns>().failure(NetworkExceptions.getDioException(e));
    }
  }

  Future<ApiResult<Campaigns>> getMyCampaigns() async{
    try {
      final response = await _dio.get(MY_CAMPAIGNS);
      return ApiResult<Campaigns>().success(Campaigns.fromJson(response.data));
    } catch (e) {
      return ApiResult<Campaigns>().failure(NetworkExceptions.getDioException(e));
    }
  }


  Future<ApiResult<Campaign>> createCampaign({required String id, required Campaign campaign}) async{
    try {
      final response = await _dio.post(CAMPAIGNS,data: campaign.toJson());
      return ApiResult<Campaign>().success(Campaign.fromJson(response.data["data"]));
    } catch (e) {
      return ApiResult<Campaign>().failure(NetworkExceptions.getDioException(e));
    }
  }

  Future<ApiResult<Campaigns>> deleteCampaign({required String id}) async{
    try {
      final response = await _dio.patch(DEL_CAMPAIGNS,data: {"id" : id});
      return ApiResult<Campaigns>().success(Campaigns.fromJson(response.data));
    } catch (e) {
      return ApiResult<Campaigns>().failure(NetworkExceptions.getDioException(e));
    }
  }


}