import 'package:authapp/core/api/endpoints.dart';

class ErrorModel {
  final String? statusCode;
  final String? errorMessage;

  ErrorModel({required this.statusCode, required this.errorMessage});
  factory ErrorModel.fromJson(json) {
    return ErrorModel(
      statusCode: json[ApiKey.status] ?? 'NotFound',
      errorMessage: json[ApiKey.errorMessage] ?? 'NotFound',
    );
  }
}
