abstract class ApiConsumer {
  Future get(String path, {dynamic data, Map<String, dynamic> QueryParameters});
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic> QueryParameters,
  });
  Future patch(
    String path, {
    dynamic data,
    Map<String, dynamic> QueryParameters,
  });
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic> QueryParameters,
  });
}
