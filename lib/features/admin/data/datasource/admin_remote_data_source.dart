
import 'dart:typed_data';

import 'package:model_3d_web/features/viewer/data/model/model_metadata.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/config/supabase_client.dart';
import '../../../../core/config/env.dart';


abstract class AdminRemoteDataSource {
  Future<ModelMetadataModel> uploadModelFile({
    required String filePath,
    required String name,
    String? description,
    required int size,
    required Stream<List<int>> fileStream,
    required void Function(double) onProgress,
  });

  Future<void> deleteModel(String id, String storagePath);
}
class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  final SupabaseClient client = SupabaseConfig.client;
  final _uuid = const Uuid();

  /// Uploads a GLB file to Supabase Storage + inserts metadata
  @override
  Future<ModelMetadataModel> uploadModelFile({
    required String filePath,
    required String name,
    String? description,
    required int size,
    required Stream<List<int>> fileStream,
    required void Function(double) onProgress,
  }) async {
    // --- Step 0: Ensure admin is signed in ---
    final user = client.auth.currentUser;
    if (user == null) {
      throw Exception(
          'Admin is not signed in. Please sign in before uploading.');
    }

    // --- Step 1: Generate unique ID and storage path ---
    final id = _uuid.v4();
    final storagePath = '$id/${filePath.split('/').last}';

    // --- Step 2: Collect bytes from stream with progress ---
    final bytes = <int>[];
    int received = 0;
    await for (final chunk in fileStream) {
      bytes.addAll(chunk);
      received += chunk.length;
      onProgress(received / size);
    }
    final uint8Bytes = Uint8List.fromList(bytes);

    // --- Step 3: Upload to Supabase Storage ---
    final res = await client.storage.from(Env.modelsBucket).uploadBinary(
          storagePath,
          uint8Bytes,
          fileOptions: FileOptions(cacheControl: '3600',
          contentType: 'model/gltf-binary',
           upsert: false),
        );

  
    // --- Step 4: Generate public URL or signed URL ---
    String publicUrl;

    // If bucket is public
    final bucketPublicUrl = client.storage.from(Env.modelsBucket).getPublicUrl(storagePath);
    if (bucketPublicUrl.contains('/public/')) {
      publicUrl = bucketPublicUrl;
    } else {
      // Private bucket → generate signed URL valid for 1 hour
      publicUrl = await client.storage
          .from(Env.modelsBucket)
          .createSignedUrl(storagePath, 3600);
    }

    // --- Step 5: Insert metadata with RLS-compliant user ---
    try {
      final inserted = await client.from('model_metadata').insert({
        'id': id,
        'name': name,
        'file_url': publicUrl,
        'description': description,
        'uploaded_at': DateTime.now().toIso8601String(),
        'storage_path': storagePath,
      }).select().single();

      return ModelMetadataModel.fromMap(inserted);
    } catch (e) {
      // Optional: delete uploaded file if insert fails
      await client.storage.from(Env.modelsBucket).remove([storagePath]);
      throw Exception('Insert failed: $e');
    }
  }

  @override
  Future<void> deleteModel(String id, String storagePath) async {
    await client.from('model_metadata').delete().eq('id', id);
    await client.storage.from(Env.modelsBucket).remove([storagePath]);
  }
}