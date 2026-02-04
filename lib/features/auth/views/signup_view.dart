import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
//import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_app/core/network/api_error.dart';
import 'package:my_app/features/auth/data/auth_repo.dart';
import 'package:my_app/root.dart';
import 'package:my_app/shared/custom_button.dart';
import '../../../shared/custom_snack.dart';
import 'package:my_app/features/auth/views/login_view.dart';
import 'package:my_app/features/auth/widgets/custom_btn.dart';
import 'package:my_app/shared/custom_text.dart';
import 'package:my_app/shared/custom_txtfield.dart';
import '../../../core/constants/app_colors.dart';
import 'package:gap/gap.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isLoading = false;
  AuthRepo authRepo = AuthRepo();
  Future<void> signup() async {
    if (formKey.currentState!.validate()) {
      try {
        setState(() => isLoading = true);
        final user = await authRepo.signup(nameController.text.trim(),
            emailController.text.trim(), passController.text.trim());
        if (user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (c) => Root()));
        }
        setState(() => isLoading = false);
      } catch (e) {
        setState(() => isLoading = false);
        String errMsg = 'Error in Register';
        if (e is ApiError) {
          errMsg = e.message;
        }
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errMsg));
      }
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
          body: Form(
            key: formKey,
            child: Column(
              children: [
                const Gap(200),
                // Image.asset('assets/logo/burger.png'),

                // SvgPicture.asset('assets/logo/logo.svg',
                //    color: AppColors.primary),
                CustomText(
                    text: ' Welcome to our app', color: AppColors.primary),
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
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const Gap(30),
                          CustomTxtfield(
                            controller: nameController,
                            hint: 'Name',
                            isPassword: false,
                          ),
                          const Gap(15),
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

                          /// Sign up
                          CustomButton(
                            height: 45,
                            gap: 10,
                            widget: isLoading
                                ? CupertinoActivityIndicator(
                                    color: AppColors.primary,
                                  )
                                : null,
                            color: Colors.white,
                            textColor: AppColors.primary,
                            text: 'Sign up',
                            onTap: signup,
                          ),
                          const Gap(10),

                          ///go to login
                          CustomAuthBtn(
                            textColor: AppColors.primary,
                            color: Colors.white,
                            text: 'Go to login',
                            onTap: () {
                              Navigator.pushReplacement(context,
                                  MaterialPageRoute(builder: (c) {
                                return const LoginView();
                              }));
                            },
                          ),
                          const Gap(200)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
