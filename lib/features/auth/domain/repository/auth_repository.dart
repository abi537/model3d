
import 'package:model_3d_web/features/auth/domain/entity/admin.dart';



abstract class AuthRepository {
  Future<AdminEntity> login(String email, String password);
  Future<void> logout();
  String? currentUserId();
}
