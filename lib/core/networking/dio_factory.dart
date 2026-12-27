import 'package:book_store_app/core/networking/api_constant.dart';
import 'package:dio/dio.dart';
//import 'package:ecom/core/networking/api_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DioFactory {
  static Dio? dio;

  static const String tokenKey = "user_token";
  static String? token;

  static Future<void> init() async {
    final pref = await SharedPreferences.getInstance();
    token = pref.getString(tokenKey);

    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.baseUrl,
        
      ),
    );

    // Add an interceptor to include the token in the request headers
    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (token != null && token!.isNotEmpty) {
            options.headers['token'] = token;
          }
          handler.next(options);
        },
      ),
    );

    dio?.interceptors.add(
      LogInterceptor(
        requestHeader: true,
        requestBody: false,
        responseHeader: true,
        responseBody: true,
      ),
    );
  }

  // Retrieve the token from SharedPreferences
  static Future<void> setToken(String value) async {
    token = value;
    final pref = await SharedPreferences.getInstance();
    await pref.setString(tokenKey, value);
  }

  // Clear the token from SharedPreferences
  static Future<void> clearToken() async {
    token = null;
    final pref = await SharedPreferences.getInstance();
    await pref.remove(tokenKey);
  }
}
