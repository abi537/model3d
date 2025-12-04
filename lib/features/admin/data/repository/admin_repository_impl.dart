


import 'package:model_3d_web/features/admin/data/datasource/admin_remote_data_source.dart';
import 'package:model_3d_web/features/admin/domain/repository/admin_repository.dart';
import 'package:model_3d_web/features/viewer/data/model/model_metadata.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remote;

  AdminRepositoryImpl({required this.remote});

  @override
  Future<ModelMetadataModel> uploadModel({
    required String filePath,
    required String name,
    String? description,
    required int size,
    required Stream<List<int>> fileStream,
    required void Function(double) onProgress,
  }) async {
    return await remote.uploadModelFile(
      filePath: filePath,
      name: name,
      description: description,
      size: size,
      fileStream: fileStream,
      onProgress: onProgress,
    );
  }

  @override
  Future<void> deleteModel(String id, String storagePath) async {
    return await remote.deleteModel(id, storagePath);
  }
}
