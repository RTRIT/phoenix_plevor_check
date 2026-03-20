import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData;
import 'package:phoenix_plevor_check/data/api/network_client.dart';
import 'package:phoenix_plevor_check/domain/auth_repository.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

class AuthRepositoryImpl implements AuthRepository {
  final _client = Get.find<HTTPProvider>();

  @override
  Future<UserModel> login({
    required String serverName,
    required String userName,
    required String password,
  }) async {
    PrefsUtils().serverName = serverName;
    //update dio base url
    _client.updateBaseUrl();
    //login
    var param = {
      'p': 'authen',
      'a': 'loginWithoutAppCodeForRFIDApp',
    };

    final formData = FormData.fromMap({
      'username': userName,
      'password': password,
    });

    var response =
        await _client.makePost('', queryParameters: param, data: formData);
    return UserModel.fromMap(response);
  }

  @override
  Future<UserModel> validateToken() async {
    try {
      var param = {
        'p': 'authen',
        'a': 'checkValidToken',
      };

      var formData = FormData.fromMap({
        'token': PrefsUtils().userToken,
      });

      var response =
          await _client.makePost('', queryParameters: param, data: formData);
      return UserModel.fromMap(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    var param = {
      'p': 'authen',
      'a': 'logout',
      'token': PrefsUtils().userToken,
    };

    await _client.makeGet('', query: param);
  }

  @override
  Future<UserModel> refreshToken() async {
    var param = {
      'p': 'authen',
      'a': 'refreshToken',
      'refresh_token': PrefsUtils().refreshToken,
    };

    var data = FormData.fromMap({
      'user_id': PrefsUtils().userId,
    });

    var response =
        await _client.makePost('', queryParameters: param, data: data);
    return UserModel.fromMap(response);
  }
}
