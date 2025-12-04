import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:model_3d_web/features/admin/domain/usescase/delete_model_usecase.dart';
import 'package:model_3d_web/features/admin/domain/usescase/upload_model_usecase.dart';
import 'package:model_3d_web/features/viewer/domain/entity/model_entity.dart';
import 'package:model_3d_web/features/viewer/domain/usecase/get_all_models_usecase.dart';

part 'admin_event.dart';
part 'admin_state.dart';


class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final UploadModelUseCase uploadUseCase;
  final DeleteModelUseCase deleteUseCase;
  final GetAllModelsUseCase getAllModels;

  AdminBloc({
    required this.uploadUseCase,
    required this.deleteUseCase,
    required this.getAllModels,
  }) : super(AdminInitial()) {
    on<LoadAdminInitialEvent>(_onLoadInitial);
    on<UploadModelEvent>(_onUpload);
    on<DeleteModelEvent>(_onDelete);
  }

  // ------------------ Load Models ------------------
  Future<void> _onLoadInitial(
      LoadAdminInitialEvent event,
      Emitter<AdminState> emit) async 
  {
    emit(AdminLoading());
    try {
      final models = await getAllModels.call();
      emit(AdminLoadedModels(models));
    } catch (e) {
      emit(AdminFailure(e.toString()));
    }
  }

  // ------------------ Upload Model ------------------
  Future<void> _onUpload(
      UploadModelEvent event,
      Emitter<AdminState> emit) async 
  {
    emit(AdminUploadProgress(0)); // start progress at 0

    try {
      final params = UploadModelParams(
        filePath: event.filePath,
        name: event.name,
        description: event.description,
        size: event.size,
        fileStream: event.fileStream,
      );

      // Upload + progress updates
      final uploadedModel = await uploadUseCase.call(params, (progress) {
        emit(AdminUploadProgress(progress)); // continuously update UI
      });

      // After upload is done, emit success
      emit(AdminUploadSuccess());

      // Then reload list
      final models = await getAllModels.call();
      emit(AdminLoadedModels(models));

    } catch (e) {
      emit(AdminFailure(e.toString()));
    }
  }

  // ------------------ Delete Model ------------------
  Future<void> _onDelete(
      DeleteModelEvent event,
      Emitter<AdminState> emit) async 
  {
    emit(AdminLoading());
    try {
      await deleteUseCase.call(id: event.id, storagePath: event.storagePath);
      
      emit(AdminDeleteSuccess());

      // reload updated model list
      final models = await getAllModels.call();
      emit(AdminLoadedModels(models));
    } catch (e) {
      emit(AdminFailure(e.toString()));
    }
  }
}
