
class ModelEntity {
  final String id;
  final String name;
  final String fileUrl;
  final String? description;
  final String storagePath;
  final DateTime uploadedAt;

  ModelEntity({
    required this.id,
    required this.name,
    required this.fileUrl,
    this.description,
    required this.uploadedAt, required this.storagePath,
  });
}
