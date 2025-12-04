part of 'admin_bloc.dart';


abstract class AdminEvent {}

class LoadAdminInitialEvent extends AdminEvent {}

class UploadModelEvent extends AdminEvent {
  final String filePath;
  final String name;
  final String? description;
  final int size;
  final Stream<List<int>> fileStream;

  UploadModelEvent({
    required this.filePath,
    required this.name,
    this.description,
    required this.size,
    required this.fileStream,
  });
}

class DeleteModelEvent extends AdminEvent {
  final String id;
  final String storagePath;
  DeleteModelEvent({required this.id, required this.storagePath});
}

