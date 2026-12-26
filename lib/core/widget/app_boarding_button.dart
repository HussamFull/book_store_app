import 'package:book_store_app/core/theme/app_color.dart';
//import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppBoardingButton extends StatelessWidget {
  final String text;
  final Color color;
  final void Function()? onTap;
  const AppBoardingButton({
    super.key,
    required this.text,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 19.h),
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(text),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: color,

          border: Border.all(
            color: color == AppColor.mainColor
                ? AppColor.mainColor
                : AppColor.dark,
          ),
        ),
      ),
    );
  }
}
