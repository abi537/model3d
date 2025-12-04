
import 'package:model_3d_web/features/viewer/data/datasource/viewer_remote_data_source.dart';
import 'package:model_3d_web/features/viewer/domain/entity/model_entity.dart';
import 'package:model_3d_web/features/viewer/domain/repository/viewer_repository.dart';

class ViewerRepositoryImpl implements ViewerRepository {
  final ViewerRemoteDataSource remote;

  ViewerRepositoryImpl({required this.remote});

  @override
  Future<List<ModelEntity>> getAllModels() async {
    final models = await remote.fetchAllModels();
    return models.map((m) => ModelEntity(
      id: m.id,
      name: m.name,
      fileUrl: m.fileUrl,
      description: m.description,
      uploadedAt: m.uploadedAt,
       storagePath: m.storagePath, 
    )).toList();
  }

  @override
  Future<ModelEntity?> getModelById(String id) async {
    final m = await remote.fetchModelById(id);
    if (m == null) return null;
    return ModelEntity(
      id: m.id,
      name: m.name,
      fileUrl: m.fileUrl,
      description: m.description,
      uploadedAt: m.uploadedAt, storagePath: m.storagePath, 
    );
  }
}
