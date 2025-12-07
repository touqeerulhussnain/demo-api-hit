abstract class BaseApiServices {
  Future<dynamic> getGetApiResponse(
    String url, {
    String? host,
    dynamic body,
    bool attachToken = true,
    bool? navigate = true,
  });

  Future<dynamic> getPostApiResponse(
    String url, {
    dynamic body,
    bool attachToken = true,
    Map<String, String>? customHeaders,
    bool? navigate = true,
  });
  
  Future<dynamic> getDeleteApiResponse(
    String url, {
    String? host,
    dynamic body,
    bool attachToken = true,
    bool? navigate = true,
  });
}
