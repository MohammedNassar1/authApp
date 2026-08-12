import 'package:authapp/core/Errors/error_model.dart';
import 'package:authapp/core/Errors/service_exception.dart';
import 'package:authapp/core/api/api_consumer.dart';
import 'package:authapp/core/api/api_interceptor.dart';
import 'package:authapp/core/api/endpoints.dart';
import 'package:dio/dio.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoints.baseUrl;
    dio.interceptors.add(ApiInterceptor());
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  @override
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? QueryParameters,
    bool isformdata = false,
  }) async {
    try {
      final response = await dio.delete(
        path,
        data: isformdata ? FormData.fromMap(data) : data,
        queryParameters: QueryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
        case DioExceptionType.sendTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.receiveTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badCertificate:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badResponse:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.cancel:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.connectionError:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.unknown:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.transformTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
      }
    }
  }

  @override
  Future get(
    String path, {
    dynamic data,
    Map<String, dynamic>? QueryParameters,
    bool isformdata = false,
  }) async {
    try {
      final response = await dio.get(
        path,
        data: isformdata ? FormData.fromMap(data) : data,
        queryParameters: QueryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
        case DioExceptionType.sendTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.receiveTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badCertificate:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badResponse:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.cancel:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.connectionError:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.unknown:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.transformTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
      }
    }
  }

  @override
  Future patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? QueryParameters,
    bool isformdata = false,
  }) async {
    try {
      final response = await dio.patch(
        path,
        data: isformdata ? FormData.fromMap(data) : data,
        queryParameters: QueryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
        case DioExceptionType.sendTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.receiveTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badCertificate:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badResponse:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.cancel:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.connectionError:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.unknown:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.transformTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
      }
    }
  }

  @override
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic>? QueryParameters,
    bool isformdata = false,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: isformdata ? FormData.fromMap(data) : data,
        queryParameters: QueryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
        case DioExceptionType.sendTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.receiveTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badCertificate:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.badResponse:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.cancel:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.connectionError:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.unknown:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );

        case DioExceptionType.transformTimeout:
          throw ServerException(
            errorModel: ErrorModel.fromJson(e.response!.data),
          );
      }
    }
  }
}
