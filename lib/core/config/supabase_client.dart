import 'package:supabase_flutter/supabase_flutter.dart';
import 'env.dart';

class SupabaseConfig {
  static Future<void> init() async {
    await Supabase.initialize(
      url: Env.supabaseUrl,
      anonKey: Env.supabaseAnonKey,
      // authCallbackUrlHostname: 'login-callback',
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
