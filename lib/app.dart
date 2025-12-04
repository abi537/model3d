
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/di/injection.dart';
import 'package:model_3d_web/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:model_3d_web/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:model_3d_web/features/viewer/presentation/bloc/viewer_bloc.dart';
import 'package:model_3d_web/routes/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<AuthBloc>()),
        BlocProvider(create: (_) => getIt<ViewerBloc>()),
        BlocProvider(create: (_) => getIt<AdminBloc>()),
      ],
      child: MaterialApp.router(
        routerDelegate: goRouter.routerDelegate,
        routeInformationParser: goRouter.routeInformationParser,
        routeInformationProvider: goRouter.routeInformationProvider,
        debugShowCheckedModeBanner: false,
        title: '3D Models Gallery',
      ),
    );
  }
}
