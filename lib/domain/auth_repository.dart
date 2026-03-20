import 'package:phoenix_plevor_check/model/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login({
    required String serverName,
    required String userName,
    required String password,
  });

  Future<UserModel> validateToken();

  Future<UserModel> refreshToken();

  Future<void> logout();
}
