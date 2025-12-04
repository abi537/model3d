
import 'package:model_3d_web/features/admin/domain/repository/admin_repository.dart';
import 'package:model_3d_web/features/viewer/data/model/model_metadata.dart';


typedef ProgressCallback = void Function(double progress);

class UploadModelParams {
  final String filePath;
  final String name;
  final String? description;
  final int size;
  final Stream<List<int>> fileStream;

  UploadModelParams({
    required this.filePath,
    required this.name,
    this.description,
    required this.size,
    required this.fileStream,
  });
}

class UploadModelUseCase {
  final AdminRepository repo;

  UploadModelUseCase(this.repo);

  Future<ModelMetadataModel> call(
    UploadModelParams params,
    ProgressCallback onProgress,
  ) {
    return repo.uploadModel(
      filePath: params.filePath,
      name: params.name,
      description: params.description,
      size: params.size,
      fileStream: params.fileStream,
      onProgress: onProgress,
    );
  }
}
