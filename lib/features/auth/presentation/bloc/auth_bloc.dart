// features/auth/presentation/bloc/auth_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../data/models/login_response_model.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthBloc({required this.loginUseCase, required this.registerUseCase}) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await loginUseCase(event.email, event.password);
    
    await result.fold(
      (failure) async => emit(AuthFailure(failure.toString())),
      (loginResponse) async {
        // Validar que el usuario tenga rol de patient
        if (loginResponse.user.role != 'patient') {
          emit(AuthFailure('Solo los pacientes pueden acceder a esta aplicación'));
          return;
        }
        
        // Guardar token en SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', loginResponse.token);
        await prefs.setString('user_id', loginResponse.user.id);
        await prefs.setString('user_name', loginResponse.user.username);
        await prefs.setString('user_email', loginResponse.user.email);
        await prefs.setString('user_role', loginResponse.user.role);
        
        if (!emit.isDone) {
          emit(AuthSuccess(loginResponse.user));
        }
      },
    );
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await registerUseCase(event.registerData);
    
    await result.fold(
      (failure) async => emit(AuthFailure(failure.toString())),
      (registerResponse) async {
        if (!emit.isDone) {
          emit(AuthSuccess(null)); // Registro exitoso
        }
      },
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_id');
    await prefs.remove('user_name');
    await prefs.remove('user_email');
    await prefs.remove('user_role');
    
    emit(AuthInitial());
  }
}