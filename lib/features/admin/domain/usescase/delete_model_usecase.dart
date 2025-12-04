

import 'package:model_3d_web/features/admin/domain/repository/admin_repository.dart';


class DeleteModelUseCase {
  final AdminRepository repo;

  DeleteModelUseCase(this.repo);

  Future<void> call({
    required String id,
    required String storagePath,
  }) {
    return repo.deleteModel(id, storagePath);
  }
}
