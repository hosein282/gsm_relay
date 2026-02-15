import 'package:eghame/data/models/campaign/campaigns.dart';
import 'package:eghame/utils/widgets/api_result.dart';
import 'package:eghame/utils/widgets/snack_bar.dart';
import 'package:get/get.dart';

import '../../../../data/models/campaign/campaign.dart';
import '../../../../data/repo/local/local_source_application_impl.dart';
import '../../../../data/repo/remote/remote_repository_impl.dart';

class MyCampaignsViewModel extends GetxController {
  LocalRepositoryApplicationImpl localRepository = Get.find(tag: "application");
  RemoteRepositoryImpl remoteRepository = Get.find(tag: "remote");

  RxList<Campaign> campaigns = <Campaign>[].obs;
  RxBool isLoading = false.obs;

  @override
  onReady() {
    super.onReady();
    getMyCampaignsTask();
  }

  getMyCampaignsTask() async {
    isLoading.value = true;
    ApiResult<Campaigns> result = await remoteRepository.getMyCampaigns();
    switch (result.status) {
      case null:
        isLoading.value = false;

        break;
      case ApiStatus.success:
        if (result.data != null && result.data!.pagination!.total != null && result.data!.pagination!.total! > 0) {
          if (result.data!.result != null) {
            campaigns.addAll(result.data!.result!);
          }
        }
        isLoading.value = false;
        break;
      case ApiStatus.failure:
        isLoading.value = false;

        break;
    }
  }


  deleteCampaign(String id)async{
  ApiResult<Campaigns> result = await remoteRepository.deleteCampaign(id: id);
  switch(result.status){
    case null:
      break;
    case ApiStatus.success:
      CustomSnackBar(status: SnackStatus.success,text: "پویش با موفقیت حذف شد");
      break;

    case ApiStatus.failure:
      break;

  }
  }
}
