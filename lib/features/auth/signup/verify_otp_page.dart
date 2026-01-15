import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/app_validators.dart';
import 'package:rayenglish/core/utils/snackbar_helper.dart';
import 'package:rayenglish/data/controller/auth_controller.dart';
import 'package:rayenglish/widgets/ray_button.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final _formKey = GlobalKey<FormState>();

class VerifyOtpPage extends ConsumerStatefulWidget {
  const VerifyOtpPage({
    super.key,
    this.email,
  });

  final String? email;

  @override
  ConsumerState<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends ConsumerState<VerifyOtpPage> {
  late TextEditingController _codeController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
    _passwordController = TextEditingController();
  }

  Future<void> _verifyAccount(String email, String code) async {
    try {
      await ref.watch(authControllerProvider.notifier).verifyOtp(email, code);
      final currentSession = Supabase.instance.client.auth.currentSession;
      if (mounted) {
        if (currentSession != null) {
          _showSetPasswordDialog();
        }
      }
    } on AuthException catch (e) {
      final message = e.toString().replaceAll('Exception:', '');

      if (mounted) {
        showSnackbar(context, type: SnackbarType.error, message: message);
      }
    }
  }

  void _showSetPasswordDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.background,

          content: SizedBox(
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('/images/lock.png', width: 50),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'Задайте пароль на свой аккаунт',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                RayTextField(
                  prefixIcon: HeroIcon(HeroIcons.key),
                  hintText: 'Введите пароль',
                  controller: _passwordController,
                  validator: AppValidators.password,
                ),
                RayButton(
                  isLoading: ref.watch(authControllerProvider),
                  onPressed: () {
                    Navigator.pop(context);
                    context.push('/dashboard');
                  },
                  text: 'Завершить регистрацию',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: SizedBox(
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                '/images/rayeng-light.png',
                width: 200,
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
              Text(
                'Верифицируйте аккаунт',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              SelectableText(
                'Для верификации введите 8-значный одноразовый пароль из вашей почты',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withAlpha(
                    150,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Form(
                key: _formKey,
                child: RayTextField(
                  prefixIcon: HeroIcon(HeroIcons.key),
                  hintText: 'Введите код',
                  validator: AppValidators.otp,
                  controller: _codeController,
                ),
              ),
              RayButton(
                isLoading: ref.watch(authControllerProvider),
                onPressed: () {
                  String code = _codeController.text;

                  if (_formKey.currentState!.validate()) {
                    _verifyAccount(widget.email!, code);
                  }

                  _showSetPasswordDialog();
                },
                text: 'Верифицировать',
              ),
              Text(
                widget.email ?? 'null',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
