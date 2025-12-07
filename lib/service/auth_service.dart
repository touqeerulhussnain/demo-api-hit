import 'package:demo_api_hit/core/constants/app_constant.dart';
import 'package:demo_api_hit/service/network_api_service.dart';

class AuthService {
  NetworkApiService service = NetworkApiService();

  static String loginUrl = "${AppConstants.baseUrl}login";

  Future<bool> login({required String email, required String password}) async {
    try {
      var response = await service.getPostApiResponse(
        loginUrl,
        body: {"email": email, "password": password},
      );
      return true;
    } catch (e) {
      rethrow;
    }
  }
}
