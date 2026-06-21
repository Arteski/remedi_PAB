import 'package:flutter/material.dart';

import 'auth_service.dart';
import 'forgot_password_page.dart';
import 'welcome_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  bool isLoading = false;
  bool hidePassword = true;

  Future<void> login() async {

    String email =
        emailController.text.trim();

    String password =
        passwordController.text.trim();

    if (email.isEmpty ||
        password.isEmpty) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    String? result =
        await authService.login(
      email: email,
      password: password,
    );

    setState(() {
      isLoading = false;
    });

    if (result == null) {

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const WelcomePage(),
        ),
        (route) => false,
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(result),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar:
          AppBar(title: const Text("Login")),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            Image(image: AssetImage("images/logo.jpg",
            ),
            width: 200,
            height: 200,
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  emailController,
              decoration:
                  const InputDecoration(
                labelText: "Email",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  passwordController,
              obscureText:
                  hidePassword,
              decoration:
                  InputDecoration(
                labelText:
                    "Password",
                border:
                    const OutlineInputBorder(),
                suffixIcon:
                    IconButton(
                  onPressed: () {
                    setState(() {
                      hidePassword =
                          !hidePassword;
                    });
                  },
                  icon: Icon(
                    hidePassword
                        ? Icons.visibility
                        : Icons
                            .visibility_off,
                  ),
                ),
              ),
            ),

            Align(
              alignment:
                  Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const ForgotPasswordPage(),
                    ),
                  );
                },
                child: const Text(
                  "Forgot Password?",
                ),
              ),
            ),

            SizedBox(
              width:
                  double.infinity,
              child:
                  ElevatedButton(
                onPressed:
                    login,
                child:
                    isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Login",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}