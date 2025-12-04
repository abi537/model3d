
import 'package:model_3d_web/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:model_3d_web/features/auth/domain/entity/admin.dart';
import 'package:model_3d_web/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AdminEntity> login(String email, String password) async {
    final model = await remoteDataSource.loginWithEmail(email, password);
    return AdminEntity(id: model.id, email: model.email);
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }

  @override
  String? currentUserId() {
    final user = remoteDataSource.getCurrentUser();
    return user?.id;
  }
}
