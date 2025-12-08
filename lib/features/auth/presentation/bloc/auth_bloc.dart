
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/features/auth/domain/entity/admin.dart';
import 'package:model_3d_web/features/auth/domain/usecase/login_usecase.dart';
import 'package:model_3d_web/features/auth/domain/usecase/logout_usecase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


part 'auth_event.dart';
part 'auth_state.dart';


class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;

  AuthBloc({required this.loginUseCase, required this.logoutUseCase}) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final admin = await loginUseCase.call(email: event.email, password: event.password);
      emit(AuthAuthenticated(admin));
    }on AuthException catch (e) {
    emit(AuthFailure(e.message)); 
  } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLogoutRequested(LogoutRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await logoutUseCase.call();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
