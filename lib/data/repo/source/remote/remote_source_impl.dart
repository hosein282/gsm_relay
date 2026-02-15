import 'package:dio/dio.dart';
import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/data/models/campaign/campaigns.dart';
import 'package:eghame/data/models/payment/payment.dart';
import 'package:eghame/data/repo/source/remote/remote_source.dart';
import 'package:eghame/utils/widgets/api_result.dart';
import 'package:get/get.dart' hide Response;

import '../../../models/user/user.dart';
import '../../api/api_service.dart';

class RemoteSourceImpl implements RemoteSource {
  ApiService service = Get.find();



  @override
  Future<ApiResult<Campaigns>> getActiveCampaigns() {
    return service.getActiveCampaigns();
  }

  @override
  Future<ApiResult<Payment>> requestPayment({required Payment payment}) {
    return service.requestPayment(payment: payment);
  }

  @override
  Future<ApiResult<User>> resetPassword({required String phone, required String newPassword, required String token}) {
    return resetPassword(phone: phone, newPassword: newPassword, token: token);
  }

  @override
  Future<ApiResult<User>> userSingIn({required String phone, required String password}) {
    return service.userSingIn(phone: phone, password: password);
  }

  @override
  Future<ApiResult<User>> userSingUp({required String phone}) {
   return service.userSingUp(phone: phone);
  }

  @override
  Future<ApiResult<User>> verifyForget({required String code, required String userId}) {
    return service.verifyForget(code: code, userId: userId);
  }

  @override
  Future<ApiResult<User>> verifyRegister({required String phone, required String password}) {
    return service.verifyRegister(phone: phone, password: password);
  }

  @override
  Future<ApiResult<User>> verifySingUp({required String phone, required String
  code}) {
    return service.verifySingUp(phone: phone, code: code);
  }

  @override
  Future<ApiResult<User>> forgetPassword({required String phone}) {
   return service.forgetPassword(phone: phone);
  }

  @override
  Future<ApiResult<User>> updateProfile({required String id, required User user}) {
   return service.updateProfile(id: id, user: user);
  }

  @override
  Future<ApiResult<Campaign>> createCampaign({required String id, required Campaign campaign}) {
    return service.createCampaign(id: id, campaign: campaign);
  }

  @override
  Future<ApiResult<Campaigns>> getMyCampaigns() {
    return service.getMyCampaigns();
  }

  @override
  Future<ApiResult<Campaigns>> deleteCampaign({required String id}) {
    return service.deleteCampaign(id: id);
  }
}