import 'package:book_store_app/Screen/auth/cubit/cubit/auth_cubit.dart';
import 'package:book_store_app/Screen/auth/ui/login_screen.dart';
import 'package:book_store_app/Screen/auth/ui/register_screen.dart';
import 'package:book_store_app/Screen/on_boarding_screen/on_boarding_screen.dart';
import 'package:book_store_app/core/routing/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AppRouter {
  static Route GenerateRoute(RouteSettings setting) {

    switch (setting.name) {
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>(
              create: (_) => AuthCubit(),
              child: LoginScreen()),
              );

        
      case Routes.onBoardingScreen:
       // final book = setting.arguments as Book;
        return MaterialPageRoute(
          builder: (_) => OnBoardingScreen(),
        );

        case Routes.registerScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>(
              create: (_) => AuthCubit(),
              child: RegisterScreen()),
              );


      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${setting.name}')),
          
            
            
          ),
        );
    }
  }
}