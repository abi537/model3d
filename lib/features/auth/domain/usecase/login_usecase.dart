import 'package:model_3d_web/features/auth/domain/entity/admin.dart';
import 'package:model_3d_web/features/auth/domain/repository/auth_repository.dart';


class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<AdminEntity> call({required String email, required String password}) async {
    return await repository.login(email, password);
  }
}
