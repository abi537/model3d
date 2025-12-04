// lib/features/admin_dashboard/presentation/pages/admin_dashboard_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:model_3d_web/core/utils/responsive.dart';
import 'package:model_3d_web/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:model_3d_web/routes/app_router.dart';
import '../bloc/admin_bloc.dart';

class AdminDashboardPage extends StatefulWidget {
  
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBloc>().add(LoadAdminInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
             
              context.push(AppRoutes.adminUpload);
            },
            icon: const Icon(Icons.upload_file),
          ),
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(LogoutRequested());
               context.go(AppRoutes.viewerList);


            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: BlocConsumer<AdminBloc, AdminState>(
        listener: (context, state) {
          if (state is AdminFailure) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AdminLoadedModels) {
            final models = state.models;
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Text('Total models: ${models.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: models.length,
                      itemBuilder: (context, index) {
                        final m = models[index];
                        return ListTile(
                          leading: const Icon(Icons.threed_rotation),
                          title: Text(m.name),
                          subtitle: Text(m.description ?? ''),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'View',
                                icon: const Icon(Icons.visibility),
                                onPressed: () => context.push(AppRoutes.viewerDetail, extra: m.id),
                              ),
                              IconButton(
                                tooltip: 'Delete',
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  // we need storage_path to delete; assume model entity includes storagePath in extended model (for simplicity prompt the admin)
                                  final storagePath = ''; // TODO: fetch storagePath if stored in ModelEntity
                                  showDialog(
                                    context: context,
                                    builder: (c) => AlertDialog(
                                      title: const Text('Confirm delete'),
                                      content: const Text('Delete this model and file?'),
                                      actions: [
                                        TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
                                        TextButton(onPressed: () {
                                             Navigator.pop(c);
                                             context.read<AdminBloc>().add(
                                                    DeleteModelEvent(                                                     id: m.id,
                                                       storagePath:
                                                          m.storagePath, // FIXED
                                                    ),
                                                 );
                                           }, child: const Text('Delete')),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (_, __) => const Divider(),
                    ),
                  )
                ],
              ),
            );
          } else if (state is AdminFailure) {
            return Center(child: Text(state.message));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
