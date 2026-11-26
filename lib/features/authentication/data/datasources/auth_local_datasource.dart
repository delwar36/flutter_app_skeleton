import 'package:injectable/injectable.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/storage/local_storage.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  String? getToken();
  Future<void> cacheUser(UserModel user);
  UserModel? getCachedUser();
  Future<void> clearAuthData();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorage localStorage;

  AuthLocalDataSourceImpl(this.localStorage);

  @override
  Future<void> cacheToken(String token) async {
    try {
      await localStorage.setString(AppConstants.tokenKey, token);
    } catch (e) {
      throw CacheException('Failed to cache auth token: $e');
    }
  }

  @override
  String? getToken() {
    return localStorage.getString(AppConstants.tokenKey);
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      await localStorage.setString(AppConstants.userKey, user.toJsonString());
    } catch (e) {
      throw CacheException('Failed to cache user profile: $e');
    }
  }

  @override
  UserModel? getCachedUser() {
    final jsonStr = localStorage.getString(AppConstants.userKey);
    if (jsonStr != null && jsonStr.isNotEmpty) {
      try {
        return UserModel.fromJsonString(jsonStr);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<void> clearAuthData() async {
    try {
      await localStorage.remove(AppConstants.tokenKey);
      await localStorage.remove(AppConstants.userKey);
    } catch (e) {
      throw CacheException('Failed to clear auth cache: $e');
    }
  }
}
