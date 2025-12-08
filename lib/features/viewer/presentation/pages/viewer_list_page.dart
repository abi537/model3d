import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/core/utils/responsive.dart';
import 'package:model_3d_web/routes/app_router.dart';
import '../bloc/viewer_bloc.dart';
import 'package:go_router/go_router.dart';

class ViewerListPage extends StatefulWidget {
  const ViewerListPage({super.key});

  @override
  State<ViewerListPage> createState() => _ViewerListPageState();
}

class _ViewerListPageState extends State<ViewerListPage> {
  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('3D Models Gallery'),
        actions: [
          IconButton(
            tooltip: 'Admin Login',
            onPressed: () => context.push(AppRoutes.login),
            icon: const Icon(Icons.admin_panel_settings),
          ),
        ],
      ),
      body: BlocBuilder<ViewerBloc, ViewerState>(
        builder: (context, state) {
          if (state is ViewerLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ViewerLoaded) {
            final models = state.models;

            if (models.isEmpty) {
              return const Center(child: Text('No models found'));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : 3,
                childAspectRatio: 1.2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: models.length,
              itemBuilder: (_, i) {
                final m = models[i];
                return GestureDetector(
                  onTap: () async {
                    // use go_router and pass model id via extra
                    await context.push(AppRoutes.viewerDetail, extra: m.id);
                    // refresh after returning
                    context.read<ViewerBloc>().add(LoadModelsEvent());
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Expanded(
                          child: Center(
                            child: Icon(
                              Icons.threed_rotation,
                              size: isMobile ? 48 : 72,
                            ),
                          ),
                        ),
                        Text(
                          m.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          m.description ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          if (state is ViewerError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
