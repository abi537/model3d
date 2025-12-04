
import 'package:model_3d_web/features/viewer/domain/entity/model_entity.dart';

abstract class ViewerRepository {
  Future<List<ModelEntity>> getAllModels();
  Future<ModelEntity?> getModelById(String id);
}
