import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final localDataSource = ref.watch(authLocalDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource, localDataSource);
});

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final responseDto = await _remoteDataSource.login(
      email: email,
      password: password,
    );
    final userEntity = responseDto.toEntity();

    // Cache user session locally
    await _localDataSource.cacheUser(userEntity);

    return userEntity;
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    return await _localDataSource.getCachedUser();
  }

  @override
  Future<void> logout() async {
    await _localDataSource.clearCachedUser();
  }
}
