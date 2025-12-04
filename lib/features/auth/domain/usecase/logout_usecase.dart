import 'package:model_3d_web/features/auth/domain/repository/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;
  LogoutUseCase(this.repository);

  Future<void> call() async {
    await repository.logout();
  }
}
