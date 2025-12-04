// lib/injection/injection.dart
import 'package:get_it/get_it.dart';
import 'package:model_3d_web/features/admin/data/datasource/admin_remote_data_source.dart';
import 'package:model_3d_web/features/admin/data/repository/admin_repository_impl.dart';
import 'package:model_3d_web/features/admin/domain/repository/admin_repository.dart';
import 'package:model_3d_web/features/admin/domain/usescase/delete_model_usecase.dart';
import 'package:model_3d_web/features/admin/domain/usescase/upload_model_usecase.dart';
import 'package:model_3d_web/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:model_3d_web/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:model_3d_web/features/auth/data/repository/auth_repository_impl.dart';
import 'package:model_3d_web/features/auth/domain/repository/auth_repository.dart';
import 'package:model_3d_web/features/auth/domain/usecase/login_usecase.dart';
import 'package:model_3d_web/features/auth/domain/usecase/logout_usecase.dart';
import 'package:model_3d_web/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:model_3d_web/features/viewer/data/datasource/viewer_remote_data_source.dart';
import 'package:model_3d_web/features/viewer/data/repository/viewer_repository_impl.dart';
import 'package:model_3d_web/features/viewer/domain/repository/viewer_repository.dart';
import 'package:model_3d_web/features/viewer/domain/usecase/get_all_models_usecase.dart';
import 'package:model_3d_web/features/viewer/domain/usecase/get_model_usecase.dart';
import 'package:model_3d_web/features/viewer/presentation/bloc/viewer_bloc.dart';



// Supabase config


final GetIt getIt = GetIt.instance;
final sl = getIt;

Future<void> init() async {
  
  //  Data Sources
  
  getIt.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl());
  getIt.registerLazySingleton<ViewerRemoteDataSource>(
      () => ViewerRemoteDataSourceImpl());
  getIt.registerLazySingleton<AdminRemoteDataSource>(
      () => AdminRemoteDataSourceImpl());

 
  // Repositories 
  
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );

  getIt.registerLazySingleton<ViewerRepository>(
    () => ViewerRepositoryImpl(remote: getIt()),
  );

  getIt.registerLazySingleton<AdminRepository>(
    () => AdminRepositoryImpl(remote: getIt()),
  );

  
  // Usecases
  
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));
  getIt.registerLazySingleton(() => LogoutUseCase(getIt()));
  getIt.registerLazySingleton(() => GetAllModelsUseCase(getIt()));
  getIt.registerLazySingleton(() => GetModelUseCase(getIt()));

  getIt.registerLazySingleton(() => UploadModelUseCase(getIt()));
  getIt.registerLazySingleton(() => DeleteModelUseCase(getIt()));

  
  // BLoCs
  
  getIt.registerFactory(() => AuthBloc(
        loginUseCase: getIt(),
        logoutUseCase: getIt(),
      ));

  getIt.registerFactory(() => ViewerBloc(
        getAll: getIt(),
        getOne: getIt(),
      ));

  getIt.registerFactory(() => AdminBloc(
        uploadUseCase: getIt(),
        deleteUseCase: getIt(),
        getAllModels: getIt(),
      ));
}
