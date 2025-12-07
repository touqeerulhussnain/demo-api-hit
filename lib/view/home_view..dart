import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/controller/auth_controller.dart';
import '/widget/custom_elevated_button.dart';
import '/core/constants/app_colors.dart';
import '/core/constants/app_sizes.dart';
import '/core/utils/dprint.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final AuthController authController = Get.find<AuthController>();
  bool isLoading = false;

  Future<void> _handleApiHit() async {
    setState(() => isLoading = true);

    try {
      dprint("Calling API from home view...");

      // Call the API hit
      final success = await authController.checkApiHit();

      if (success) {
        dprint("API Hit successful");
        Get.snackbar(
          'Success',
          'API hit successful!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        dprint("API Hit failed");
        Get.snackbar(
          'Error',
          'API hit failed. Please try again.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      dprint("API Hit error: $e");
      Get.snackbar(
        'Error',
        'An error occurred during API call',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.padding20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile Photo - Using Icon
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.blue, width: 3),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Icon(
                    Icons.person,
                    size: 100,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 40),
                // User Info Text
                const Text(
                  'Welcome to Home',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Tap the button below to hit the API',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 40),
                // API Hit Button
                CustomElevatedButton(
                  title: isLoading ? 'Hitting API...' : 'Hit API',
                  backgroundColor: Colors.blue,
                  borderColor: Colors.blue,
                  onPress: isLoading ? () {} : _handleApiHit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
