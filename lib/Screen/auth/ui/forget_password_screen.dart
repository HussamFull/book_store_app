import 'package:book_store_app/Screen/auth/cubit/cubit/auth_cubit.dart';
import 'package:book_store_app/Screen/auth/ui/login_screen.dart';
import 'package:book_store_app/core/widget/app_boarding_button.dart';
import 'package:book_store_app/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_color.dart';

// 25 .2

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void sendCode() {
    if (!formKey.currentState!.validate()) return;
    context.read<AuthCubit>().forgetPassword(email: emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.gray_light,
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          builder: (context, state) {
            final isLoading = state is ForgetPasswordLoadingState;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      LocaleKeys.forgot_password.tr(),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 32,
                        height: 1.2,
                        color: AppColor.dark,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      LocaleKeys.dont_worry_it_occurs.tr(),
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                        color: AppColor.gray,
                      ),
                    ),
                    SizedBox(height: 30),

                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        hintText: LocaleKeys.enter_your_email.tr(),
                        hintStyle: TextStyle(
                          color: AppColor.gray,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        filled: true,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.gray,
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColor.mainColor,
                            width: 1.5,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Colors.redAccent,
                            width: 1.2,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Colors.redAccent,
                            width: 1.4,
                          ),
                        ),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return LocaleKeys.plz_enter_your_email.tr();
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 28),
                    isLoading
                        ? Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: CircularProgressIndicator(
                                color: AppColor.mainColor,
                              ),
                            ),
                          )
                        : AppBoardingButton(
                            text: LocaleKeys.send_code.tr(),
                            color: AppColor.mainColor,
                            onTap: sendCode,
                          ),

                    SizedBox(height: 240),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          LocaleKeys.remember_password.tr(),
                          style: TextStyle(
                            color: AppColor.dark,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        // Navigation to Login Screen   GestureDetector  == inkWell
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                            );
                          },
                          child: Text(
                            LocaleKeys.login.tr(),
                            style: TextStyle(
                              color: AppColor.mainColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
          listener: (context, state) {
            if (state is ForgetPasswordSuccessState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.msg),
                  backgroundColor: Colors.green,
                ),
              );
              //todo : verify
            }
            if (state is ForgetPasswordErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMsg),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
