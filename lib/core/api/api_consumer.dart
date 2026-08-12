abstract class ApiConsumer {
  Future get(String path, {dynamic data, Map<String, dynamic> QueryParameters,bool isformdata});
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic> QueryParameters,
    bool isformdata
  });
  Future patch(
    String path, {
    dynamic data,
    Map<String, dynamic> QueryParameters,
    bool isformdata
  });
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic> QueryParameters,
    bool isformdata
  });
}
