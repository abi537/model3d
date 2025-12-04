part of 'admin_bloc.dart';




abstract class AdminState {}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

class AdminUploadProgress extends AdminState {
  final double progress;
  AdminUploadProgress(this.progress);
}

class AdminUploadSuccess extends AdminState {}

class AdminDeleteSuccess extends AdminState {}

class AdminFailure extends AdminState {
  final String message;
  AdminFailure(this.message);
}

class AdminLoadedModels extends AdminState {
  final List<ModelEntity> models;
  AdminLoadedModels(this.models);
}
