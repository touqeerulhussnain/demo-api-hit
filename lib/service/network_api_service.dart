import 'package:dio/dio.dart';

import '/core/utils/dprint.dart';
import 'base_api_service.dart';

class NetworkApiService extends BaseApiServices {
  final Dio _dio = Dio();

  @override
  Future<dynamic> getGetApiResponse(
    String url, {
    String? host,
    dynamic body,
    bool attachToken = true,
    bool? navigate = true,
  }) async {
    try {
      dprint("API Hit GET: $url");
      dprint("API Hit Payload: $body");
      final headers = await _getHeaders(attachToken: attachToken);
      final response = await _dio.get(url, options: Options(headers: headers));
      return _handleResponse(response, navigate: navigate);
    } on DioException catch (e) {
      return _handleDioError(e, navigate: navigate);
    } catch (e) {
      dprint("getGetApiResponse Unknown Error:$e");
    }
  }

  @override
  Future<dynamic> getDeleteApiResponse(
    String url, {
    String? host,
    dynamic body,
    bool attachToken = true,
    bool? navigate = true,
  }) async {
    try {
      dprint("API Hit DELETE: $url");
      dprint("API Hit Payload: $body");
      final headers = await _getHeaders(attachToken: attachToken);
      final response = await _dio.delete(
        url,
        options: Options(headers: headers),
      );
      return _handleResponse(response, navigate: navigate);
    } on DioException catch (e) {
      return _handleDioError(e, navigate: navigate);
    } catch (e) {
      dprint("getGetApiResponse Unknown Error:$e");
    }
  }

  @override
  Future<dynamic> getPostApiResponse(
    String url, {
    dynamic body,
    bool attachToken = true,
    Map<String, String>? customHeaders,
    bool? navigate = true,
  }) async {
    dprint("API Hit POST: $url");
    dprint("API Hit Payload: $body");
    try {
      final headers = await _getHeaders(attachToken: attachToken);
      final response = await _dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );
      return _handleResponse(response, navigate: navigate);
    } on DioException catch (e) {
      return _handleDioError(e, navigate: navigate);
    } catch (e) {
      dprint("getPostApiResponse Unknown Error:$e");
    }
  }

  Future<Map<String, String>> _getHeaders({bool attachToken = true}) async {
    String token = "";
    return {
      if (attachToken && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  dynamic _handleDioError(DioException error, {bool? navigate = true}) async {
    return null;
  }

  Response? _handleResponse(Response response, {bool? navigate = true}) {
    dprint("Api Response ${response.statusCode} : ${response.data} ");
    switch (response.statusCode) {
      case 200:
      case 201:
      case 202:
      case 204:
        return response;

      case 400:
        return null;

      case 401:
        return null;
      case 403:
      case 404:
      case 405:
        return null;
      case 408:
        return null;
      case 422:
        // throw UnauthorisedException(response.data['detail'].toString());
        return response;
      case 500:
      case 502:
        return null;

      default:
        return null;
    }
  }
}
