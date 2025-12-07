import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/controller/auth_controller.dart';
import '/widget/custom_elevated_button.dart';
import '/widget/custom_textfield.dart';
import '/core/constants/app_colors.dart';
import '/core/constants/app_sizes.dart';
import '/core/utils/dprint.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthController authController = Get.put(AuthController());
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.padding16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // Email TextField
              CustomTextField(
                controller: emailController,
                hintText: 'Enter your email',
                labelText: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              // Password TextField
              CustomTextField(
                controller: passwordController,
                hintText: 'Enter your password',
                labelText: 'Password',
                keyboardType: TextInputType.text,
                obscure: true,
              ),
              const SizedBox(height: 40),
              // Login Button
              CustomElevatedButton(
                title: isLoading ? 'Logging in...' : 'Login',
                backgroundColor: Colors.blue,
                borderColor: Colors.blue,
                onPress: isLoading
                    ? () {}
                    : () async {
                        final success = await authController.login(
                          context,
                          emailController.text,
                          passwordController.text,
                        );
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
