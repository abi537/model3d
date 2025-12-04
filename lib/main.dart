import 'package:flutter/material.dart';
import 'package:model_3d_web/app.dart';
import 'package:model_3d_web/bloc_observer.dart';
import 'di/injection.dart' as di;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/config/supabase_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.init();

  await di.init(); // dependency injection registrations
  Bloc.observer = AppBlocObserver();
  runApp(const App());
}
