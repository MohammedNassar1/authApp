import 'package:authapp/Cache/cache_helper.dart';
import 'package:authapp/core/Errors/service_exception.dart';
import 'package:authapp/core/api/api_consumer.dart';
import 'package:authapp/core/api/endpoints.dart';
import 'package:authapp/models/sign_in_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.api}) : super(AuthInitial());
  final ApiConsumer api;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  SignInModel? token;
  signIn() async {
    try {
      emit(AuthLoading());
      Response response = await api.post(
        EndPoints.signIn,
        data: {ApiKey.userName: email.text, ApiKey.password: password.text},
      );
      token = SignInModel.fromjson(response);
      final decodedtoken = JwtDecoder.decode(token!.token);
      CacheHelper().setData(key: 'token', value: token!.token);
      CacheHelper().setData(key: 'id', value: decodedtoken['id']);
      emit(SignInSuccess());
    } on ServerException catch (e) {
      emit(SignInFailure(errorMessage: e.errorModel.errorMessage));
    }
  }
}
