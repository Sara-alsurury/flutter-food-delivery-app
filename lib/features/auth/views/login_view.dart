import 'package:flutter/material.dart';
//import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_app/core/constants/app_colors.dart';
import 'package:my_app/core/network/api_error.dart';
import 'package:my_app/features/auth/data/auth_repo.dart';
import 'package:my_app/features/auth/views/signup_view.dart';
import 'package:my_app/features/auth/widgets/custom_btn.dart';
import 'package:my_app/root.dart';
import 'package:my_app/shared/custom_snack.dart';
import 'package:my_app/shared/custom_text.dart';
import 'package:my_app/shared/custom_txtfield.dart';
import 'package:gap/gap.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController(text: 'sara11@gmail.com');
  final passController = TextEditingController(text: '123456789');
  bool isLoading = false;
  final authRepo = AuthRepo();

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => isLoading = true);

    try {
      final user = await authRepo.login(
        emailController.text.trim(),
        passController.text.trim(),
      );
      if (user != null) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Root()));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        customSnack(e is ApiError ? e.message : 'Unhandled login error'),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const Gap(200),
                  //  Image.asset('assets/logo/burger.png'),
                  // SvgPicture.asset('assets/logo/logo.svg',
                  //     color: AppColors.primary),
                  const Gap(10),
                  CustomText(
                    text: 'Welcome Back, Discover The Fast Food',
                    color: AppColors.primary,
                    size: 13,
                    weight: FontWeight.w500,
                  ),
                  const Gap(60),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(30),
                          topLeft: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Gap(30),
                          CustomTxtfield(
                            controller: emailController,
                            hint: 'Email Address',
                            isPassword: false,
                          ),
                          const Gap(15),
                          CustomTxtfield(
                            controller: passController,
                            hint: 'Password',
                            isPassword: true,
                          ),
                          const Gap(20),
                          CustomAuthBtn(
                            color: AppColors.primary,
                            textColor: Colors.white,
                            text: 'Login ',
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                print('success login');
                              }
                            },
                          ),
                          const Gap(15),
                          CustomAuthBtn(
                            textColor: AppColors.primary,
                            color: Colors.white,
                            text: 'Create Account ? ',
                            onTap: () {
                              Navigator.pushReplacement(context,
                                  MaterialPageRoute(builder: (c) {
                                return const SignupView();
                              }));
                            },
                          ),

                          ///Guset
                          const Gap(20),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (c) {
                                return Root();
                              }));
                            },
                            child: const CustomText(
                              text: 'Continue as a guest ?',
                              size: 13,
                              color: Colors.orange,
                              weight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
