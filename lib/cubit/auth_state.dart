part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class SignInSuccess extends AuthState {}

final class SignInFailure extends AuthState {
  final String errorMessage;

  SignInFailure({required this.errorMessage});
}

final class UploadPic extends AuthState {}

final class SignUpSuccess extends AuthState {}

final class SignUpfailure extends AuthState {
  final String errorMessage;

  SignUpfailure({required this.errorMessage});
}

final class getSuccess extends AuthState {
  final ProfileModel user;

  getSuccess({required this.user});
}

final class getFailure extends AuthState {}
