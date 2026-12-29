import 'package:book_store_app/Screen/auth/ui/login_screen.dart';
import 'package:book_store_app/core/theme/app_color.dart';
import 'package:book_store_app/core/widget/app_boarding_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../generated/locale_keys.g.dart';

class PasswordChangedScreen extends StatelessWidget {
  const PasswordChangedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.gray_light,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff18C07A),
                ),

                child: const Icon(Icons.check, color: Colors.white, size: 52),
              ),
              const SizedBox(height: 32),
              Text(
                LocaleKeys.password_changed.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  color: AppColor.dark,
                ),
              ),
              
              const SizedBox(height: 12),
              Text(
                LocaleKeys.password_changed_successfully_desc.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                  color: AppColor.dark,
                ),
              ),
              const SizedBox(height: 36),
              AppBoardingButton(
                text: LocaleKeys.back_to_login.tr(),
                color: AppColor.mainColor,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}