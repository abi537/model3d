import 'package:bloc/bloc.dart';

import 'package:model_3d_web/features/viewer/domain/entity/model_entity.dart';
import 'package:model_3d_web/features/viewer/domain/usecase/get_all_models_usecase.dart';
import 'package:model_3d_web/features/viewer/domain/usecase/get_model_usecase.dart';

part 'viewer_event.dart';
part 'viewer_state.dart';



class ViewerBloc extends Bloc<ViewerEvent, ViewerState> {
  final GetAllModelsUseCase getAll;
  final GetModelUseCase getOne;

  ViewerBloc({required this.getAll, required this.getOne}) : super(ViewerInitial()) {
    on<LoadModelsEvent>(_onLoadModels);
    on<LoadSingleModelEvent>(_onLoadSingle);
  }

  Future<void> _onLoadModels(LoadModelsEvent event, Emitter<ViewerState> emit) async {
    emit(ViewerLoading());
    try {
      final models = await getAll.call();
      emit(ViewerLoaded(models));
    } catch (e) {
      emit(ViewerError(e.toString()));
    }
  }

  Future<void> _onLoadSingle(LoadSingleModelEvent event, Emitter<ViewerState> emit) async {
    emit(ViewerLoading());
    try {
      final model = await getOne.call(event.id);
      if (model != null) {
        emit(ViewerSingleLoaded(model));
      } else {
        emit(ViewerError('Model not found'));
      }
    } catch (e) {
      emit(ViewerError(e.toString()));
    }
  }
}

