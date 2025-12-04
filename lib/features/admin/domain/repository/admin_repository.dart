import 'package:model_3d_web/features/viewer/data/model/model_metadata.dart';


abstract class AdminRepository {
  Future<ModelMetadataModel> uploadModel({
    required String filePath,
    required String name,
    String? description,
    required int size,
    required Stream<List<int>> fileStream,
    required void Function(double) onProgress,
  });

  Future<void> deleteModel(String id, String storagePath);
}
