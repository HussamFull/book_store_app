import 'package:bloc/bloc.dart';
import 'package:book_store_app/Screen/auth/data/repo/auth_repo.dart';
import 'package:book_store_app/core/networking/api_result.dart';
import 'package:book_store_app/core/networking/dio_factory.dart';
import 'package:meta/meta.dart';



part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  // Register 
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    final result = await AuthRepo.register(
      name: name,
      email: email,
      password: password,
      rePassword: rePassword,
      phone: phone,
    );
    await result.when(
      success: (token) async {
        await DioFactory.setToken(token);
        emit(AuthSuccessState(token));
      },
      error: (message) {
        emit(AuthErrorState(message));
      },
    );
  }

// Repo {Server} ==> Cubit ==> UI 
  // Login

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoadingState());
    final result = await AuthRepo.login(email: email, password: password);
   
    await result.when(
      success: (token) async {
        await DioFactory.setToken(token);
        emit(AuthSuccessState(token));
      },
      error: (message) {
        emit(AuthErrorState(message));
      },
    );
  }


// Forget Password
  Future<void>forgetPassword({required String email})async{
    emit(ForgetPasswordLoadingState());
    final result=await AuthRepo.forgetPassword(email: email);
    result.when(success: (message){
      emit(ForgetPasswordSuccessState(message));
    }, error: (message){
      emit(ForgetPasswordErrorState(message));
    });
  }

  //  Verify Reset Code
  Future<void>verifyResetCode({required  String resetCode})async{
    emit(verifyResetCodeLoading());
    final result=await AuthRepo.verifyResetCode(resetCode: resetCode);
    result.when(success: (status){
      emit(verifyResetCodeSuccess(status));
    }, error: (errorMsg){
      emit(verifyResetCodeError(errorMsg));
    });
  }

  // Cubit state  ==> Repo {Server}   ==> Cubit auth/// ==> UI


  // Reset Password
Future<void>resetPassword({required String email , required String newPassword})async{
    emit(ResetPasswordLoadingState());
    final result=await AuthRepo.resetPassword(email: email, newPassword: newPassword);
    await result.when(success: (token)async{
      await DioFactory.setToken(token);
      emit(ResetPasswordSuccessState(token));

    }, error: (errorMsg){
      emit(ResetPasswordError(errorMsg));
    });
}
}