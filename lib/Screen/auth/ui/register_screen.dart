import 'package:book_store_app/Screen/auth/cubit/cubit/auth_cubit.dart';
import 'package:book_store_app/Screen/auth/ui/login_screen.dart';
import 'package:book_store_app/core/theme/app_color.dart';
import 'package:book_store_app/core/widget/app_boarding_button.dart';
import 'package:book_store_app/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

// The state class for the RegisterScreen widget.
class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

// Flags to control the visibility of password fields.
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

// Method to handle the registration process.
  void register() {

    if (!formKey.currentState!.validate()) return;

    // Call the register method from AuthCubit with the provided user details.
    context.read<AuthCubit>().register(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
      rePassword: confirmPasswordController.text,
      phone: phoneController.text.trim(),
    );
  }

  InputDecoration _buildInputDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        color: AppColor.dark.withValues(alpha: 0.55),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      filled: true,
      fillColor: AppColor.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.gray, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.mainColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.gray_light,
      body: SafeArea(

        // Use BlocConsumer to listen for state changes and build the UI accordingly.
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccessState) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Account created success"),
                  backgroundColor: Colors.green,
                ),
              );
              // Navigate to the LoginScreen after successful registration.
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            }
            // Show an error message if registration fails.
            if (state is AuthErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },

          // Build the UI based on the current state of AuthCubit.
          builder: (context, state) {
            final isLoading = state is AuthLoadingState;

            // Use SingleChildScrollView to allow scrolling when the keyboard is open.
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),

              child: Form(
                key: formKey,

                child: Column(
                  // Stretch the children to fill the available width.
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => Navigator.maybePop(context),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColor.gray),
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: AppColor.dark,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),

                    // Display the registration title.
                    Text(
                      LocaleKeys.Hello_Register_to_get_started.tr(),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 32,
                        height: 1.2,
                        color: AppColor.dark,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Username input field with validation.
                    TextFormField(
                      controller: nameController,
                      textInputAction: TextInputAction.next,
                      decoration: _buildInputDecoration(hintText: 'Username'),
                      // Validate that the name field is not empty.
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "please enter name";
                        }
                        return null;
                      },
                    ),

                    // Email input field with validation.
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: _buildInputDecoration(hintText: 'Email'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "please enter email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    // Phone input field with validation.
                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      decoration: _buildInputDecoration(hintText: 'Phone'),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "please enter phone";
                        }
                        return null;
                      },
                    ),


                    const SizedBox(height: 14),
                    // Password input field with validation.
                    TextFormField(
                      controller: passwordController,
                      obscureText: obscurePassword,
                      textInputAction: TextInputAction.next,
                      decoration: _buildInputDecoration(
                        hintText: 'Password',
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                          // Toggle the visibility of the password field.
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColor.dark.withValues(alpha: 0.55),
                            size: 20,
                          ),
                        ),
                      ),
                      // Validate that the password field is not empty.
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "please enter password";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: obscureConfirmPassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => register(),
                      decoration: _buildInputDecoration(
                        hintText: 'Confirm password',
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscureConfirmPassword = !obscureConfirmPassword;
                            });
                          },
                          icon: Icon(
                            obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColor.dark.withValues(alpha: 0.55),
                            size: 20,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "please confirm password";
                        }
                        if (value != passwordController.text) {
                          return "Password confirmation does not match";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    isLoading
                        ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: CircularProgressIndicator(
                          color: AppColor.mainColor,
                        ),
                      ),
                    )
                        : AppBoardingButton(
                      text: 'Register',
                      color: AppColor.mainColor,
                      onTap: register,
                    ),
                    const SizedBox(height: 44),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account? ",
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
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                            );
                          },
                          child: Text(
                            "Login Now",
                            style: TextStyle(
                              color: AppColor.mainColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}