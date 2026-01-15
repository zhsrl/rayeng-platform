import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabaseAuthProvider = Provider<Supabase>((ref) => Supabase.instance);
final authRepoProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(supabaseAuthProvider)),
);

class AuthRepository {
  AuthRepository(this._supabase);

  final Supabase _supabase;

  Future signInWithEmailAndPassword(String email, String password) async {
    try {
      await _supabase.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } on AuthException catch (e) {
      throw Exception(_handleAuthError(e));
    }
  }

  // CREATE NEW USER BY ONE-TIME-PASSWORD (OTP)
  // First step. Send code to email
  Future<void> signUpWithOTP(String email) async {
    try {
      await _supabase.client.auth.signInWithOtp(
        email: email,
        shouldCreateUser: true,
      );
    } on AuthException catch (e) {
      throw Exception(_handleAuthError(e));
    }
  }

  // Second step. Verify account
  Future<void> verifyOtp(String email, String code) async {
    try {
      await _supabase.client.auth.verifyOTP(
        type: OtpType.email,
        email: email.trim(),
        token: code.trim(),
      );
    } on AuthException catch (e) {
      throw Exception(e);
    }
  }

  String _handleAuthError(AuthException error) {
    final code = error.statusCode;
    final msg = error.message.toLowerCase();

    switch (code) {
      case '400':
        if (msg.contains('invalid login credentials')) {
          return 'Неверный логин или пароль';
        }
        if (msg.contains('email not confirmed')) {
          return 'Email не подтвержден';
        }
        return 'Ошибка валидации данных (400)';

      case '401':
        // 401 - Unauthorized (нет доступа или токен истек)
        return 'Ошибка доступа. Попробуйте войти снова.';

      case '422':
        // 422 - Unprocessable Entity (ошибки валидации формата)
        if (msg.contains('password')) {
          return 'Пароль слишком короткий или слабый';
        }
        return 'Неверный формат данных (422)';

      case '429':
        // 429 - Too Many Requests (лимит запросов)
        return 'Слишком много попыток. Подождите минуту.';

      case '500':
        // 500 - Ошибка на сервере Supabase
        return 'Ошибка сервера. Попробуйте позже.';

      default:
        // Если код неизвестен или null
        return 'Ошибка авторизации: ${error.message}';
    }
  }
}
