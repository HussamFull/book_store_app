import 'package:book_store_app/core/theme/app_color.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    
    return InkWell(
      onTap: (){
        Navigator.of(context).pop();
      },
      child: Container(
        padding: EdgeInsets.all(12),
        child: Icon(Icons.arrow_back),
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.gray),
          borderRadius: BorderRadius.all(
            Radius.circular(12.0),
          ),
        ),
      ),
    );
  }
}