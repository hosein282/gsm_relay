

import 'package:get/get.dart';

import '../data/repo/local/local_source_application_impl.dart';

class RepositoryApplicationDI {
  void initDI() {
    Get.put(LocalRepositoryApplicationImpl(), tag: "application");
  }
}
