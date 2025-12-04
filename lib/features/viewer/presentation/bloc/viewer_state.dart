part of 'viewer_bloc.dart';

abstract class ViewerState {}

class ViewerInitial extends ViewerState {}

class ViewerLoading extends ViewerState {}

class ViewerLoaded extends ViewerState {
  final List<ModelEntity> models;
  ViewerLoaded(this.models);
}

class ViewerError extends ViewerState {
  final String message;
  ViewerError(this.message);
}

class ViewerSingleLoaded extends ViewerState {
  final ModelEntity model;
  ViewerSingleLoaded(this.model);
}

