import 'package:authapp/core/Errors/service_exception.dart';
import 'package:authapp/core/api/api_consumer.dart';
import 'package:authapp/core/api/endpoints.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.api}) : super(AuthInitial());
  final ApiConsumer api;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  signIn() async {
    try {
      emit(AuthLoading());
      await api.post(
        EndPoints.signIn,
        data: {ApiKey.userName: email.text, ApiKey.password: password.text},
      );
      emit(SignInSuccess());
    } on ServerException catch (e) {
      emit(SignInFailure(errorMessage: e.errorModel.errorMessage));
    }
  }
}
