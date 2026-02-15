import 'package:get/get_connect/http/src/response/response.dart';

import '../../../../utils/widgets/api_result.dart';
import '../../../models/campaign/campaign.dart';
import '../../../models/campaign/campaigns.dart';
import '../../../models/payment/payment.dart';
import '../../../models/user/user.dart';

abstract class RemoteSource {


  //////////////////////////////////////////////////////////
  Future<ApiResult<User>> userSingIn({required String phone, required String password});
  Future<ApiResult<User>> userSingUp({required String phone});
  Future<ApiResult<User>> verifySingUp({required String phone, required String code});
  Future<ApiResult<User>> forgetPassword({required String phone});
  Future<ApiResult<User>> verifyForget({ required String code,required String userId});
  Future<ApiResult<User>> verifyRegister({required String phone ,required String password});
  Future<ApiResult<User>> resetPassword({required String phone, required String newPassword,required String token});
  Future<ApiResult<User>> updateProfile({required String id, required User user});
////////////////////////////////////////////////////

  Future<ApiResult<Payment>> requestPayment({required Payment payment});
  Future<ApiResult<Campaigns>> getActiveCampaigns();
  Future<ApiResult<Campaign>> createCampaign({required String id, required Campaign campaign});
  Future<ApiResult<Campaigns>> getMyCampaigns();
  Future<ApiResult<Campaigns>> deleteCampaign({required String id});


}