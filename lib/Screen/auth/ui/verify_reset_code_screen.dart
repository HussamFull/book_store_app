import 'package:book_store_app/Screen/auth/cubit/cubit/auth_cubit.dart';
import 'package:book_store_app/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_color.dart';
import '../../../core/widget/app_boarding_button.dart';



class VerifyResetCodeScreen extends StatefulWidget {
  final String email;
  const VerifyResetCodeScreen({super.key, required this.email});

  @override
  State<VerifyResetCodeScreen> createState() => _VerifyResetCodeScreenState();
}

class _VerifyResetCodeScreenState extends State<VerifyResetCodeScreen> {
  final formKey = GlobalKey<FormState>();
  final codeController = TextEditingController();

  @override
  void dispose() {
    codeController.dispose();
    super.dispose();
  }

  void verifyCode() {
    if (!formKey.currentState!.validate()) return;
    context.read<AuthCubit>().verifyResetCode(resetCode: codeController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.gray_light,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is verifyResetCodeSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "${LocaleKeys.code_verified.tr()} (${state.status})",
                ),
                backgroundColor: Colors.green,
              ),
            );
            // TODO: create password
          }

          if (state is verifyResetCodeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMsg),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is verifyResetCodeLoading;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LocaleKeys.verify_reset_code.tr(),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 32,
                      color: AppColor.dark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "${LocaleKeys.enter_the_code_sent_to.tr()} ${widget.email}",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      color: AppColor.gray,
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextFormField(
                    controller: codeController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    decoration: InputDecoration(
                      hintText: LocaleKeys.enter_reset_code.tr(),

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
                        return LocaleKeys.please_enter_code.tr();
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
                          text: LocaleKeys.verify_code.tr(),
                          color: AppColor.mainColor,
                          onTap: verifyCode,
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}