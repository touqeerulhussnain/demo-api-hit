import 'package:demo_api_hit/core/exceptions/app_exceptions.dart';
import 'package:demo_api_hit/core/exceptions/global_error_handler.dart';
import 'package:demo_api_hit/core/utils/app_navigator.dart';
import 'package:demo_api_hit/service/auth_service.dart';
import 'package:demo_api_hit/view/home_view..dart';
import 'package:get/get.dart';
import '/core/utils/dprint.dart';
import '/service/network_api_service.dart';

class AuthController extends GetxController {
  final NetworkApiService _networkApiService = NetworkApiService();
  AuthService authService = AuthService();

  /// Login - GET request
  Future<void> login(context, String email, String password) async {
    try {
      var response = await authService.login(email: email, password: password);
      if (response) {
        AppNavigator.to(context, HomeView());
      } else {}
    } on AppException catch (e) {
      globalHandleError(e);
    } catch (e) {
      dprint("Error in login: $e");
    }
  }

  /// Check API Hit - POST request
  Future<bool> checkApiHit() async {
    try {
      dprint("Starting API hit...");

      // Dummy API endpoint
      const String url = "https://api.example.com/check";
      final Map<String, dynamic> body = {
        "status": "checking",
        "timestamp": DateTime.now().toString(),
      };

      final response = await _networkApiService.getPostApiResponse(
        url,
        body: body,
        attachToken: false,
      );

      if (response != null) {
        dprint("API Hit Successful: ${response.data}");
        return true;
      } else {
        dprint("API Hit Failed: Response is null");
        return false;
      }
    } catch (e) {
      dprint("Error in checkApiHit: $e");
      return false;
    }
  }
}
