
import 'package:model_3d_web/features/viewer/domain/entity/model_entity.dart';
import 'package:model_3d_web/features/viewer/domain/repository/viewer_repository.dart';

class GetModelUseCase {
  final ViewerRepository repository;
  GetModelUseCase(this.repository);

  Future<ModelEntity?> call(String id) async {
    return await repository.getModelById(id);
  }
}
