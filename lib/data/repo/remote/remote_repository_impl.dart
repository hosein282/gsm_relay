import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:eghame/data/models/campaign/campaigns.dart';
import 'package:eghame/data/models/payment/payment.dart';
import 'package:eghame/data/models/user/user.dart';
import 'package:eghame/data/repo/remote/remote_repository.dart';
import 'package:eghame/utils/widgets/api_result.dart';
import 'package:get/get.dart' hide Response;

import '../source/remote/remote_source_impl.dart';

class RemoteRepositoryImpl implements RemoteRepository {
  RemoteSourceImpl remoteSource = Get.find();

  @override
  Future<ApiResult<User>> forgetPassword({required String phone}) {
    return remoteSource.forgetPassword(phone: phone);
  }

  @override
  Future<ApiResult<Campaigns>> getActiveCampaigns() {
    return remoteSource.getActiveCampaigns();
  }

  @override
  Future<ApiResult<Payment>> requestPayment({required Payment payment}) {
    return remoteSource.requestPayment(payment: payment);
  }

  @override
  Future<ApiResult<User>> resetPassword({required String phone, required String newPassword, required String token}) {
    return remoteSource.resetPassword(phone: phone, newPassword: newPassword, token: token);
  }

  @override
  Future<ApiResult<User>> userSingIn({required String phone, required String password}) {
    return remoteSource.userSingIn(phone: phone, password: password);
  }

  @override
  Future<ApiResult<User>> userSingUp({required String phone}) {
    return remoteSource.userSingUp(phone: phone);
  }

  @override
  Future<ApiResult<User>> verifyForget({required String code, required String userId}) {
    return remoteSource.verifyForget(code: code, userId: userId);
  }

  @override
  Future<ApiResult<User>> verifyRegister({required String phone, required String password}) {
    return remoteSource.verifyRegister(phone: phone, password: password);
  }

  @override
  Future<ApiResult<User>> verifySingUp({required String phone, required String code}) {
    return remoteSource.verifySingUp(phone: phone, code: code);
  }

  @override
  Future<ApiResult<User>> updateProfile({required String id, required User user}) {
   return remoteSource.updateProfile(id: id,user: user);
  }

  @override
  Future<ApiResult<Campaign>> createCampaign({required String id, required Campaign campaign}) {
    return remoteSource.createCampaign(id: id, campaign: campaign);
  }

  @override
  Future<ApiResult<Campaigns>> getMyCampaigns() {
    return remoteSource.getMyCampaigns();
  }

  @override
  Future<ApiResult<Campaigns>> deleteCampaign({required String id}) {
    return remoteSource.deleteCampaign(id: id);
  }





}
