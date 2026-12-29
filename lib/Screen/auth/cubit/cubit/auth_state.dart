
part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoadingState extends AuthState {}

final class AuthSuccessState extends AuthState {
  final String token;

  AuthSuccessState(this.token);
}

final class AuthErrorState extends AuthState {
  final String errorMessage;

  AuthErrorState(this.errorMessage);
}

// forget password
final class ForgetPasswordLoadingState extends AuthState{}
final class ForgetPasswordSuccessState extends AuthState{
  final String msg;
  ForgetPasswordSuccessState(this.msg);
}
final class ForgetPasswordErrorState extends AuthState{
  final String errorMsg;
  ForgetPasswordErrorState(this.errorMsg);

}

// verify reset code
final class verifyResetCodeLoading extends AuthState{}
final class verifyResetCodeSuccess extends AuthState{
  final String status ;
  verifyResetCodeSuccess(this.status);
}
final class verifyResetCodeError extends AuthState{
  final String errorMsg ;
  verifyResetCodeError(this.errorMsg);
}



// reset password
final class ResetPasswordLoadingState extends AuthState{}
final class ResetPasswordSuccessState extends AuthState{
  final String token ;
  ResetPasswordSuccessState(this.token);
}
final class ResetPasswordError extends AuthState{
  final String errorMsg ;
  ResetPasswordError(this.errorMsg);
}

// Cubit state///  ==> Repo {Server} ==> Cubit ==> UI