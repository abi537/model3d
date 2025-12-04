
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/core/utils/responsive.dart';

import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../bloc/viewer_bloc.dart';

class ViewerDetailPage extends StatefulWidget {
  
  final String? modelId;
  const ViewerDetailPage({super.key, this.modelId});

  @override
  State<ViewerDetailPage> createState() => _ViewerDetailPageState();
}

class _ViewerDetailPageState extends State<ViewerDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final idArg = widget.modelId;
      if (idArg != null && idArg.isNotEmpty) {
        context.read<ViewerBloc>().add(LoadSingleModelEvent(idArg));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Scaffold(
      appBar: AppBar(title: const Text('3D Viewer')),
      body: BlocBuilder<ViewerBloc, ViewerState>(
        builder: (context, state) {
          if (state is ViewerLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ViewerSingleLoaded) {
            final m = state.model;
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 900),
                        child: ModelViewer(
                          src: m.fileUrl,
                          alt: m.name,
                          ar: false,
                          autoRotate: true,
                          cameraControls: true,
                          poster: null,
                          backgroundColor: const Color(0x00000000),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(m.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(m.description ?? ''),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: m.fileUrl));
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Model URL copied')));
                        },
                        icon: const Icon(Icons.copy),
                        label: const Text('Copy URL'),
                      ),
                    ],
                  )
                ],
              ),
            );
          } else if (state is ViewerError) {
            return Center(child: Text(state.message));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
