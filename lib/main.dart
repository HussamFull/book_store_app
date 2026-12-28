import 'package:book_store_app/EcomarceApp.dart';
import 'package:book_store_app/core/helper/bloc_observer.dart';
import 'package:book_store_app/core/networking/dio_factory.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

//import 'package:flutter/cupertino.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();

  // Token
  final SharedPreferences pref = await SharedPreferences.getInstance();

  String? token = pref.getString('token');

  // Dio Factory
  DioFactory.init();

  // Screens + Localization 
  await Future.wait(
      [
        // ScreenUtil initialization
        ScreenUtil.ensureScreenSize(),

        // Localization initialization can be added here if needed
        EasyLocalization.ensureInitialized(),


        


      ]
  );
  await DioFactory.init(); // Initialize DioFactory after SharedPreferences is ready
  final String? token = DioFactory.token; // Retrieve the token from DioFactory

  
  runApp(
    //MyApp(token: token),
    EasyLocalization(
      supportedLocales:  [Locale('en'), Locale('ar'), Locale('de')], 
      path: 'assets/translations',
      child:EcomarceApp(token: token),)

  );
}
