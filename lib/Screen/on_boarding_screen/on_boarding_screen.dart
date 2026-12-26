import 'package:book_store_app/core/routing/routes.dart';
import 'package:book_store_app/core/theme/app_color.dart';
import 'package:book_store_app/core/widget/app_boarding_button.dart';
import 'package:book_store_app/generated/assets.gen.dart';
import 'package:book_store_app/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
//import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        //height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Assets.images.bookiaBackGrund.image().image,
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 8.0.h),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              SizedBox(height: 50.h),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      final currentLanguage = context.locale.languageCode;

                      if (currentLanguage == 'ar') {
                        context.setLocale(const Locale('en'));
                      } else if (currentLanguage == 'en') {
                        context.setLocale(const Locale('de'));
                      } else {
                        context.setLocale(const Locale('ar'));
                      }
                    },
                    child: const Icon(Icons.language),
                  ),
                ],
              ),

              SizedBox(height: 100.h),
              Assets.images.splashScreen.image(),
              SizedBox(height: 28.h),

              Text(
                LocaleKeys.welcome.tr(),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              Spacer(),

              AppBoardingButton(
                text: LocaleKeys.login.tr(),
                color: AppColor.mainColor,
                onTap: () {
                  Navigator.pushNamed(context, Routes.loginScreen);
                },
              ),
              SizedBox(height: 20.h),
              AppBoardingButton(
                text: LocaleKeys.register.tr(),
                color: AppColor.white,
                onTap: () {
                  Navigator.pushNamed(context, Routes.registerScreen);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
