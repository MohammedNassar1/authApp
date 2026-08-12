import 'package:authapp/core/api/endpoints.dart';

class SignInModel {
  final String token;

  SignInModel({required this.token});
  factory SignInModel.fromjson(json) {
    return SignInModel(token: json[ApiKey.token]);
  }
}
