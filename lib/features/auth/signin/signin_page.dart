import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/app_validators.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';
import 'package:rayenglish/core/utils/snackbar_helper.dart';
import 'package:rayenglish/data/controller/auth_controller.dart';
import 'package:rayenglish/data/providers/theme_provider.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import 'package:rayenglish/widgets/ray_button.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final _formKey = GlobalKey<FormState>();

class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  String errorText = '';

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: 'admin@admin.kz');
    _passwordController = TextEditingController(text: '123123');
  }

  Future _signIn(
    String email,
    String password,
  ) async {
    try {
      await ref.read(authControllerProvider.notifier).signIn(email, password);

      final currentUser = Supabase.instance.client.auth.currentUser;

      if (currentUser != null) {
        if (mounted) {
          context.go('/courses');
        }
      }
    } catch (e) {
      final message = e.toString().replaceAll('Exception:', '');

      errorText = message;

      if (mounted) {
        showSnackbar(context, type: SnackbarType.error, message: message);
      }
    }

    // debugPrint('auth success: ${Supabase.instance.client.auth.currentUser}');
  }

  Widget _buildSelectTab() {
    final palette = context.palette;
    return Container(
      width: double.infinity,
      height: 55,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppTheme.accent1,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => context.go('/signup'),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    'Регистрация',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 5,
          ),
          Expanded(
            child: GestureDetector(
              child: Container(
                decoration: BoxDecoration(
                  color: palette.secondary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    'Вход',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SizedBox(
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Consumer(
                  builder: (context, ref, child) {
                    final themeMode = ref.watch(themeModeProvider.notifier);

                    return GestureDetector(
                      onTap: () {
                        themeMode.toggle();
                      },
                      child: Image.asset(
                        '/images/rayeng-light.png',
                        width: 200,
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: 10,
                ),

                Divider(
                  color: AppTheme.borderColor.withAlpha(50),
                ),
                SizedBox(
                  height: 10,
                ),
                _buildSelectTab(),
                SizedBox(
                  height: 10,
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      RayTextField(
                        prefixIcon: HeroIcon(HeroIcons.envelope),
                        controller: _emailController,
                        validator: AppValidators.email,
                        hintText: 'Эл. почта',
                      ),
                      RayTextField(
                        prefixIcon: HeroIcon(HeroIcons.lockClosed),
                        controller: _passwordController,
                        validator: AppValidators.password,
                        hintText: 'Пароль',
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: context.screenWidth,
                  child: RayButton(
                    isLoading: ref.watch(authControllerProvider),
                    onPressed: () {
                      String email = _emailController.text.trim();
                      String password = _passwordController.text.trim();

                      if (_formKey.currentState!.validate()) {
                        _signIn(email, password);
                      }
                    },
                    text: 'Войти в аккаунт',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
