import 'package:dio/dio.dart';

import '../../../../core/networking/api_constant.dart';
import '../../../../core/networking/dio_factory.dart';
import '../../../../core/networking/api_result.dart';

//  Repo ==> von Server 

class AuthRepo {
  static Future<ApiResult<String>> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    try {
      final response = await DioFactory.dio!.post(
        ApiConstant.register,
        data: {
          "name": name,
          "email": email,
          "password": password,
          "rePassword": rePassword,
          "phone": phone,
        },
      );


      final String token = response.data['token'];
      return ApiResult.success(token);
    } on DioException catch (e) {
      final message =
          e.response?.data?['message'] ?? e.message ?? "Register failed";
      return ApiResult.error(message.toString());
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }


// Repo {Server } ==> Cubit ==> UI 
// Login ==> von Server
  static Future<ApiResult<String>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await DioFactory.dio!.post(
        ApiConstant.login,
        data: {"email": email, "password": password},
      );

      // return ApiResult.success(token);
      final String token = response.data['token'];
      return ApiResult.success(token);
      
    } on DioException catch (e) {
      
      final message =
          e.response?.data?['message'] ?? e.message ?? "login failed";
      return ApiResult.error(message);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }


// Repo {Server } ==> Cubit ==> UI 


// Forget Password 
  static Future<ApiResult<String>> forgetPassword({
    required String email,
  }) async {
    try {
      final response = await DioFactory.dio!.post(
        ApiConstant.forgetPassword,
        data: {"email": email},
      );
      final String message =
          response.data["message"]?.toString() ??
          "reset code sent to your email";
      return ApiResult.success(message);
    } on DioException catch (e) {
      final message =
          e.response?.data?['message'] ??
          e.message ??
          "failed to send reset code";
      return ApiResult.error(message);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }


// verify reset code
  static Future<ApiResult<String>>verifyResetCode({required String resetCode})async{
    try{
      final response=await DioFactory.dio!.post(
        ApiConstant.verifyResetCode, 
        data: {
          "resetCode":resetCode
        }
      );
      //  
      final String status=response.data['status']?.toString()??"Success";
      return ApiResult.success(status);

    }on DioException catch(e){
      final message=e.response?.data?['message']??e.message??"invalid code";
      return ApiResult.error(message);
    }
    catch(e){
      return ApiResult.error(e.toString());
    }
  }

// Cubit state  ==> Repo {Server}///   ==> Cubit ==> UI
  // reset password
  static Future<ApiResult<String>> resetPassword({
    required String email,
    required String newPassword
})async{
    try{
      final response=await DioFactory.dio!.put(
        ApiConstant.resetPassword ,
        data: {
          "email":email,
          "newPassword":newPassword
        });
      final String token=response.data['token'];
      return ApiResult.success(token);

    }on DioException catch(e){
      final message=e.response?.data?['message'] ??e.message ??"failed reset password";
     return ApiResult.error(message);
    }
    catch(e){
 return ApiResult.error(e.toString());
    }}}