// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../core/network/dio_client.dart' as _i571;
import '../../core/network/network_info.dart' as _i892;
import '../../core/storage/local_storage.dart' as _i140;
import '../../features/authentication/data/datasources/auth_local_datasource.dart'
    as _i1040;
import '../../features/authentication/data/datasources/auth_remote_datasource.dart'
    as _i14;
import '../../features/authentication/data/repositories/auth_repository_impl.dart'
    as _i317;
import '../../features/authentication/domain/repositories/auth_repository.dart'
    as _i742;
import '../../features/authentication/domain/usecases/get_current_user.dart'
    as _i1044;
import '../../features/authentication/domain/usecases/login.dart' as _i831;
import '../../features/authentication/domain/usecases/logout.dart' as _i943;
import '../../features/authentication/presentation/bloc/auth_bloc.dart'
    as _i180;
import '../../features/home/data/datasources/home_remote_datasource.dart'
    as _i278;
import '../../features/home/data/repositories/home_repository_impl.dart'
    as _i76;
import '../../features/home/domain/repositories/home_repository.dart' as _i0;
import '../../features/home/domain/usecases/get_home_items.dart' as _i566;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i892.NetworkInfo>(() => _i892.NetworkInfoImpl());
    gh.lazySingleton<_i140.LocalStorage>(
      () => _i140.LocalStorageImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i571.DioClient>(
      () => _i571.DioClient(
        dio: gh<_i361.Dio>(),
        localStorage: gh<_i140.LocalStorage>(),
      ),
    );
    gh.lazySingleton<_i1040.AuthLocalDataSource>(
      () => _i1040.AuthLocalDataSourceImpl(gh<_i140.LocalStorage>()),
    );
    gh.lazySingleton<_i14.AuthRemoteDataSource>(
      () => _i14.AuthRemoteDataSourceImpl(gh<_i571.DioClient>()),
    );
    gh.lazySingleton<_i278.HomeRemoteDataSource>(
      () => _i278.HomeRemoteDataSourceImpl(gh<_i571.DioClient>()),
    );
    gh.lazySingleton<_i742.AuthRepository>(
      () => _i317.AuthRepositoryImpl(
        remoteDataSource: gh<_i14.AuthRemoteDataSource>(),
        localDataSource: gh<_i1040.AuthLocalDataSource>(),
        networkInfo: gh<_i892.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i1044.GetCurrentUserUseCase>(
      () => _i1044.GetCurrentUserUseCase(gh<_i742.AuthRepository>()),
    );
    gh.lazySingleton<_i831.LoginUseCase>(
      () => _i831.LoginUseCase(gh<_i742.AuthRepository>()),
    );
    gh.lazySingleton<_i943.LogoutUseCase>(
      () => _i943.LogoutUseCase(gh<_i742.AuthRepository>()),
    );
    gh.lazySingleton<_i0.HomeRepository>(
      () => _i76.HomeRepositoryImpl(
        remoteDataSource: gh<_i278.HomeRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i566.GetHomeItemsUseCase>(
      () => _i566.GetHomeItemsUseCase(gh<_i0.HomeRepository>()),
    );
    gh.factory<_i180.AuthBloc>(
      () => _i180.AuthBloc(
        loginUseCase: gh<_i831.LoginUseCase>(),
        logoutUseCase: gh<_i943.LogoutUseCase>(),
        getCurrentUserUseCase: gh<_i1044.GetCurrentUserUseCase>(),
      ),
    );
    gh.factory<_i202.HomeBloc>(
      () =>
          _i202.HomeBloc(getHomeItemsUseCase: gh<_i566.GetHomeItemsUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
