
import 'package:model_3d_web/features/auth/data/model/admin_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/supabase_client.dart';


abstract class AuthRemoteDataSource {
  Future<AdminModel> loginWithEmail(String email, String password);
  Future<void> logout();
  User? getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient client = SupabaseConfig.client;

  @override
  Future<AdminModel> loginWithEmail(String email, String password) async {
    final res = await client.auth.signInWithPassword(email: email, password: password);

    if (res.user == null) {
      throw Exception('Login failed');
    }

    final user = res.user!;
    return AdminModel(id: user.id, email: user.email ?? email);
  }

  @override
  Future<void> logout() async {
    await client.auth.signOut();
  }

  @override
  User? getCurrentUser() {
    return client.auth.currentUser;
  }
}
