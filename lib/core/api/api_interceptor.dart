import 'package:authapp/Cache/cache_helper.dart';
import 'package:authapp/core/api/endpoints.dart';
import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiKey.token] =
        CacheHelper().getData(key: ApiKey.token) != null
        ? 'Bearer  ${{CacheHelper().getData(key: ApiKey.token)}}'
        : null;
    super.onRequest(options, handler);
  }
}
