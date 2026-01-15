import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rayenglish/features/auth/signin/signin_page.dart';
import 'package:rayenglish/features/auth/signup/signup_page.dart';
import 'package:rayenglish/features/auth/signup/verify_otp_page.dart';
import 'package:rayenglish/features/home/home_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/signin',
    routes: [
      GoRoute(
        path: '/dashboard',
        pageBuilder: (context, state) {
          return NoTransitionPage(child: HomePage());
        },
      ),
      GoRoute(
        path: '/signin',
        pageBuilder: (context, state) => NoTransitionPage(
          child: SignInPage(),
        ),
      ),
      GoRoute(
        path: '/signup',
        pageBuilder: (context, state) {
          return NoTransitionPage(
            child: SignUpPage(),
          );
        },
      ),
      GoRoute(
        path: '/verify-account',
        pageBuilder: (context, state) {
          final email = state.uri.queryParameters['email'];

          return NoTransitionPage(child: VerifyOtpPage(email: email));
        },
      ),
    ],
  );
});
