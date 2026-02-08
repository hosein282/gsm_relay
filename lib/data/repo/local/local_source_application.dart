import '../../models/token/token.dart';
import '../../models/user/user.dart';

abstract class LocalRepositoryApplication {

  saveUser(User user);

  User? getUser();


  removeDeviceData(String phone);

  saveToken(String token);
  saveRefreshToken(String token);
  String? getRefreshToken();


  saveFirstEnterStatus();

  int isFirstEnter();
  String? getToken();

  clearLogs();

  wipe();
}
