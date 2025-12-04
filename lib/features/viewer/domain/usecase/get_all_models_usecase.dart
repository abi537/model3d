
import 'package:model_3d_web/features/viewer/domain/entity/model_entity.dart';
import 'package:model_3d_web/features/viewer/domain/repository/viewer_repository.dart';

class GetAllModelsUseCase {
  final ViewerRepository repository;
  GetAllModelsUseCase(this.repository);

  Future<List<ModelEntity>> call() async {
    return await repository.getAllModels();
  }
}
