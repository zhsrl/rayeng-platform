import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rayenglish/core/router/adapive_page.dart';
import 'package:rayenglish/features/admin/courses/screens/courses_screen.dart';
import 'package:rayenglish/features/admin/lessons/screens/lesson_detail_screen.dart';
import 'package:rayenglish/features/admin/lessons/screens/lesson_editor_screen.dart';
import 'package:rayenglish/features/admin/modules/screens/module_detail_screen.dart';
import 'package:rayenglish/features/admin/sections/screens/section_detail_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/signin/signin_page.dart';
import '../../features/auth/signup/signup_page.dart';
import '../../features/auth/signup/verify_otp_page.dart';
import '../../features/home/home_page.dart';
import '../../features/admin/courses/screens/course_detail_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final supabase = Supabase.instance.client;
  return GoRouter(
    initialLocation: '/courses',
    refreshListenable: GoRouterRefreshStream(supabase.auth.onAuthStateChange),
    redirect: (context, state) {
      final session = supabase.auth.currentSession;

      final location = state.uri.toString();
      final isAuthPage = location == '/signin' || location == '/signup';

      if (session == null && !isAuthPage) {
        return '/signin';
      }

      if (session != null && isAuthPage) {
        return '/courses';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/signin',
        pageBuilder: (context, state) => adaptivePage(
          context: context,
          child: SignInPage(),
        ),
      ),
      GoRoute(
        path: '/signup',
        pageBuilder: (context, state) => adaptivePage(
          context: context,
          child: SignUpPage(),
        ),
      ),
      GoRoute(
        path: '/verify-account',
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];
          return VerifyOtpPage(email: email);
        },
      ),
      GoRoute(
        path: '/lesson-edit/:lessonId',
        pageBuilder: (context, state) {
          final id = state.pathParameters['lessonId'];
          return adaptivePage(
            context: context,
            child: LessonEditorScreen(lessonId: id),
          );
        },
      ),
      ShellRoute(
        builder: (context, state, child) {
          return HomePage(
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/courses',
            pageBuilder: (context, state) {
              return adaptivePage(context: context, child: CoursesScreen());
            },
          ),
          GoRoute(
            path: '/courses/:courseId',
            pageBuilder: (context, state) {
              final courseId = state.pathParameters['courseId']!;
              return adaptivePage(
                context: context,
                child: CourseDetailScreen(courseId: courseId),
              );
            },
          ),

          GoRoute(
            path: '/modules/:moduleId',
            pageBuilder: (context, state) {
              final moduleId = state.pathParameters['moduleId']!;
              return adaptivePage(
                context: context,
                child: ModuleDetailScreen(moduleId: moduleId),
              );
            },
          ),
          GoRoute(
            path: '/lessons/:lessonId',
            pageBuilder: (context, state) {
              final lessonId = state.pathParameters['lessonId']!;
              return adaptivePage(
                context: context,
                child: LessonDetailScreen(lessonId: lessonId),
              );
            },
          ),
          GoRoute(
            path: '/sections/:sectionId',
            pageBuilder: (context, state) {
              final sectionId = state.pathParameters['sectionId']!;
              return adaptivePage(
                context: context,
                child: SectionDetailScreen(sectionId: sectionId),
              );
            },
          ),
        ],
      ),
    ],
  );
});

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<AuthState> stream) {
    notifyListeners();
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
