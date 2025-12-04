part of 'viewer_bloc.dart';


abstract class ViewerEvent {}

class LoadModelsEvent extends ViewerEvent {}

class LoadSingleModelEvent extends ViewerEvent {
  final String id;
  LoadSingleModelEvent(this.id);
}

