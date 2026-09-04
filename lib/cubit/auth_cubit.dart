import 'package:authapp/Cache/cache_helper.dart';
import 'package:authapp/core/Errors/service_exception.dart';
import 'package:authapp/core/api/api_consumer.dart';
import 'package:authapp/core/api/endpoints.dart';
import 'package:authapp/models/profile_model.dart';
import 'package:authapp/models/sign_in_model.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.api}) : super(AuthInitial());
  final ApiConsumer api;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController firstName = TextEditingController();
  final TextEditingController emailUp = TextEditingController();
  final TextEditingController passwordUp = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  XFile? uploadPic;
  SignInModel? token;
  uploadProfilePic(dynamic image) {
    uploadPic = image;
    emit(UploadPic());
  }

  signIn() async {
    try {
      emit(AuthLoading());
      dynamic response = await api.post(
        EndPoints.signIn,
        data: {ApiKey.userName: email.text, ApiKey.password: password.text},
      );
      token = SignInModel.fromjson(response);
      final decodedtoken = JwtDecoder.decode(token!.token);
      CacheHelper().setData(key: ApiKey.token, value: token!.token);
      CacheHelper().setData(key: 'id', value: decodedtoken['id']);
      emit(SignInSuccess());
    } on ServerException catch (e) {
      emit(SignInFailure(errorMessage: e.errorModel.errorMessage!));
    }
  }

  signUp() async {
    try {
      emit(AuthLoading());
      await api.post(
        EndPoints.signUp,
        data: {
          ApiKey.firstName: firstName.text,
          ApiKey.lastName: lastName.text,
          ApiKey.userName: emailUp.text,
          ApiKey.password: passwordUp.text,
        },
      );
      emit(SignUpSuccess());
    } on ServerException catch (e) {
      emit(SignUpfailure(errorMessage: e.errorModel.errorMessage!));
    }
  }

  get() async {
    try {
      emit(AuthLoading());
      var response = await api.get(EndPoints.get);
      emit(getSuccess(user: ProfileModel.formjson(response)));
    } on Exception catch (e) {
      emit(getFailure());
    }
  }
}
