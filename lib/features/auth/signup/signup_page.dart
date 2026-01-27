import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/app_validators.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';
import 'package:rayenglish/core/utils/snackbar_helper.dart';
import 'package:rayenglish/data/controller/auth_controller.dart';
import 'package:rayenglish/widgets/ray_button.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';

final _formKey = GlobalKey<FormState>();

class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignUpPage> {
  late TextEditingController _emailController;

  String errorText = '';

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
  }

  Future _signUpWithOtp(
    String email,
  ) async {
    try {
      await ref.read(authControllerProvider.notifier).signUpWithOtp(email);

      if (mounted) {
        Navigator.pop(context);
        context.go(
          Uri(
            path: '/verify-account',
            queryParameters: {
              'email': _emailController.text,
            },
          ).toString(),
        );
      }
    } catch (e) {
      final message = e.toString().replaceAll('Exception:', '');

      errorText = message;

      if (mounted) {
        showSnackbar(context, type: SnackbarType.error, message: message);
      }
    }
  }

  Widget _buildSelectTab() {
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
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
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
              onTap: () => context.push('/signin'),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    'Вход',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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

  void _selectAccountTypeDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            bool isLoading = ref.watch(authControllerProvider);
            return AlertDialog(
              backgroundColor: AppTheme.background,

              title: Text(
                'Выберите тип аккаунта',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              content: Stack(
                children: [
                  AbsorbPointer(
                    absorbing: isLoading,
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            String email = _emailController.text;
                            _signUpWithOtp(email);
                          },
                          child: Container(
                            width: 200,
                            height: 180,
                            decoration: BoxDecoration(
                              color: AppTheme.accent1,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  '/images/teacher.png',
                                  width: 50,
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'Предподаватель',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'Вы обучаете детей как педагог или сотрудник администрации школы',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white.withAlpha(150),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Container(
                          width: 200,
                          height: 180,
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.accent1,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                '/images/student.png',
                                width: 50,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Ученик',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Вы проходите курс обучения у учителей или в учебных центрах',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withAlpha(150),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isLoading)
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(200),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: LoadingAnimationWidget.fourRotatingDots(
                              color: Colors.white,
                              size: 50,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
                _buildSelectTab(),
                SizedBox(
                  height: 10,
                ),
                Form(
                  key: _formKey,
                  child: RayTextField(
                    prefixIcon: HeroIcon(HeroIcons.envelope),
                    controller: _emailController,
                    validator: AppValidators.email,
                    hintText: 'Эл. почта',
                  ),
                ),

                SizedBox(
                  width: context.screenWidth,
                  child: RayButton(
                    isLoading: ref.watch(authControllerProvider),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _selectAccountTypeDialog();
                      }
                    },
                    text: 'Зарегистрироваться',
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

    super.dispose();
  }
}
