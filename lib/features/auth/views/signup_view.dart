import 'package:flutter/material.dart';
//import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_app/features/auth/views/login_view.dart';
import 'package:my_app/features/auth/widgets/custom_btn.dart';
import 'package:my_app/shared/custom_text.dart';
import 'package:my_app/shared/custom_txtfield.dart';
import '../../../core/constants/app_colors.dart';
import 'package:gap/gap.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passController = TextEditingController();
    // TextEditingController confirmPassController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return GestureDetector(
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
              CustomText(text: ' Welcome to our app', color: AppColors.primary),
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
                        CustomAuthBtn(
                          color: AppColors.primary,
                          textColor: Colors.white,
                          text: 'Sign Up',
                          onTap: () {
                            if (formKey.currentState!.validate()) {
                              print('success regist');
                            }
                          },
                        ),
                        const Gap(10),

                        ///go to login
                        CustomAuthBtn(
                          textColor: AppColors.primary,
                          color: Colors.white,
                          text: 'Go to login',
                          onTap: () {
                            Navigator.push(context,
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
    );
  }
}
