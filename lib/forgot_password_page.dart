import 'package:flutter/material.dart';

import 'auth_service.dart';

class ForgotPasswordPage
    extends StatefulWidget {
  const ForgotPasswordPage(
      {super.key});

  @override
  State<ForgotPasswordPage>
      createState() =>
          _ForgotPasswordPageState();
}

class _ForgotPasswordPageState
    extends State<ForgotPasswordPage> {

  final emailController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  Future<void> sendEmail() async {

    String email =
        emailController.text.trim();

    String? result =
        await authService
            .forgotPassword(email);

    if (result == null) {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Email reset berhasil dikirim",
          ),
        ),
      );

      Navigator.pop(context);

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
      appBar: AppBar(
        title:
            const Text("Forgot Password"),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [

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

            const SizedBox(height: 20),

            SizedBox(
              width:
                  double.infinity,
              child:
                  ElevatedButton(
                onPressed:
                    sendEmail,
                child: const Text(
                  "Send to Email",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}