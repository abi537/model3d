import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/di/injection.dart';
import 'package:model_3d_web/features/admin/presentation/pages/admin_dashboard_page.dart';
import 'package:model_3d_web/features/admin/presentation/pages/upload_page.dart';
import 'package:model_3d_web/features/auth/presentation/bloc/pages/login_page.dart';
import 'package:model_3d_web/features/viewer/presentation/bloc/viewer_bloc.dart';
import '../features/viewer/presentation/pages/viewer_list_page.dart';
import '../features/viewer/presentation/pages/viewer_detail_page.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const viewerList = '/';
  static const viewerDetail = '/viewer/detail';
  static const login = '/login';
  static const admin = '/admin';
  static const adminUpload = '/admin/upload';
}

final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.viewerList,
  routes: <GoRoute>[
    // GoRoute(
    //   path: AppRoutes.viewerList,
    //   name: 'viewerList',
    //   builder: (context, state) => const ViewerListPage(),
    // ),
    GoRoute(
      path: AppRoutes.viewerList,
      name: 'viewerList',
      builder: (context, state) {
        return BlocProvider.value(
          value: context.read<ViewerBloc>()..add(LoadModelsEvent()),
          child: const ViewerListPage(),
        );
      },
    ),

    //   path: AppRoutes.viewerDetail,
    //   name: 'viewerDetail',
    //   builder: (context, state) {
    //     final id = state.extra as String?;
    //     return ViewerDetailPage(modelId: id);
    //   },
    // ),
    GoRoute(
      path: AppRoutes.viewerDetail,
      name: "viewerDetail",
      builder: (context, state) {
        final id = state.extra as String;

        return BlocProvider(
          create: (_) => sl<ViewerBloc>()..add(LoadSingleModelEvent(id)),
          child: const ViewerDetailPage(),
        );
      },
    ),

    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoutes.admin,
      name: 'admin',
      builder: (context, state) => const AdminDashboardPage(),
    ),
    GoRoute(
      path: AppRoutes.adminUpload,
      name: 'adminUpload',
      builder: (context, state) => const UploadPage(),
    ),
  ],
  errorBuilder: (context, state) => const ViewerListPage(),
);
