
import 'package:model_3d_web/features/viewer/data/model/model_metadata.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/supabase_client.dart';

abstract class ViewerRemoteDataSource {
  Future<List<ModelMetadataModel>> fetchAllModels();
  Future<ModelMetadataModel?> fetchModelById(String id);
}

class ViewerRemoteDataSourceImpl implements ViewerRemoteDataSource {
  final SupabaseClient client = SupabaseConfig.client;

  @override
  Future<List<ModelMetadataModel>> fetchAllModels() async {
    final res = await client
        .from('model_metadata')
        .select()
        .order('uploaded_at', ascending: false) as List<dynamic>;
    return res.map((e) => ModelMetadataModel.fromMap(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<ModelMetadataModel?> fetchModelById(String id) async {
    final res = await client.from('model_metadata').select().eq('id', id).single();
   
    return ModelMetadataModel.fromMap(res as Map<String, dynamic>);
  }
}
