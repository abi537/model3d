
class ModelMetadataModel {
  final String id;
  final String name;
  final String fileUrl;
  final String? description;
  final String storagePath; 
  final DateTime uploadedAt;

  ModelMetadataModel({
    required this.id,
    required this.name,
    required this.fileUrl,
    this.description,
    required this.uploadedAt, required this.storagePath,
  });

  factory ModelMetadataModel.fromMap(Map<String, dynamic> map) {
    return ModelMetadataModel(
      id: map['id']?.toString() ?? '',
      name: map['name'] ?? '',
      fileUrl: map['file_url'] ?? map['fileUrl'] ?? '',
      description: map['description'],
      uploadedAt: DateTime.tryParse(map['uploaded_at']?.toString() ?? '') ?? DateTime.now(),
       storagePath: map['storage_path'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'file_url': fileUrl,
      'description': description,
      'uploaded_at': uploadedAt.toIso8601String(),
    };
  }
}