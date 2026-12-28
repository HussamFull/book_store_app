import 'package:book_store_app/Screen/auth/cubit/cubit/auth_cubit.dart';
import 'package:book_store_app/Screen/auth/ui/forget_password_screen.dart';
import 'package:book_store_app/Screen/auth/ui/register_screen.dart';
import 'package:book_store_app/core/theme/app_color.dart';
import 'package:book_store_app/core/widget/app_boarding_button.dart';
import 'package:book_store_app/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;

// Repo {Server} ==> Cubit ==> UI
  void login() {
    if (!formKey.currentState!.validate()) return;
    context.read<AuthCubit>().login(
      email: emailController.text,
      password: passwordController.text,
    );
  }
  // 
  InputDecoration buildInputDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    //
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        color: AppColor.dark,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      // fill field 
      filled: true,
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.gray, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.mainColor, width: 1.2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.red, width: 1.2),
      ),
    );
  }

// Bulid UI ==> Login Screen ==> BlocConsumer ==> Cubit ==> Repo {Server} ==> UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.gray_light,
      // BlocConsumer ==> Cubit ==> Repo {Server} ==> UI
      body: BlocConsumer<AuthCubit, AuthState>(
        builder: (context, state) {
          // 
          final isLoading = state is AuthLoadingState;
          // SingleChildScrollView ==> Scroll 
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                // Build UI elements
                children: [
                  SizedBox(height: 28),
                  Text(
                    LocaleKeys.welcome_back_glad_to_see_you_again.tr(),
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 30,
                      color: AppColor.dark,
                    ),
                  ),
                  SizedBox(height: 32),
                  TextFormField(
                    controller: emailController,
                    decoration: buildInputDecoration(
                      hintText: "Enter your email",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  // Password field with visibility toggle
                  TextFormField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    decoration: buildInputDecoration(
                      hintText: "Enter your password",
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter password";
                      }
                      return null;
                    },
                  ),

                  // Forget password navigation
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ForgetPasswordScreen(),
                        ),
                      );
                    },

                    child: Text(
                      LocaleKeys.forgot_password.tr(),
                    ),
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
                          text: LocaleKeys.login.tr(),
                          color: AppColor.mainColor,
                          onTap: login,
                        ),


                  SizedBox(height: 40),
                  // Navigation to Register Screen
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                         LocaleKeys.dont_have_account_?.tr(),
                        
                        style: TextStyle(
                          color: AppColor.dark,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => RegisterScreen()),
                          );
                        },
                        child: Text(
                          LocaleKeys.Register_Now.tr(),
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

        // BlocConsumer ==> Cubit ==> Repo {Server} ==> UI
        listener: (context, state) {
          if (state is AuthSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("login success"),
                backgroundColor: Colors.green,
              ),
            );

            //todo:home screen
          }
          // BlocConsumer ==> Cubit ==> Repo {Server} ==> UI
          if (state is AuthErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      ),
    );
  }
}