import 'package:flutter/material.dart';

import 'auth_service.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  final namaController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final instagramController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  bool isLoading = false;
  bool hidePassword = true;

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    passwordController.dispose();
    instagramController.dispose();
    super.dispose();
  }

  Future<void> register() async {

    String nama =
        namaController.text.trim();

    String email =
        emailController.text.trim();

    String password =
        passwordController.text.trim();

    String instagram =
        instagramController.text.trim();

    if (nama.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        instagram.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Lengkapi semua data"),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    String? result =
        await authService.register(
      nama: nama,
      email: email,
      password: password,
      instagram: instagram,
    );

    setState(() {
      isLoading = false;
    });

    if (result == null) {

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginPage(),
        ),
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
      appBar: AppBar(
        title:
            const Text("Register"),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            Image(image: AssetImage("images/logo.jpg",
            ),
            width: 200,
            height: 200,
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  namaController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Nama Lengkap",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  instagramController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Instagram",
                border:
                    OutlineInputBorder(),
              ),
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

            const SizedBox(height: 20),

            SizedBox(
              width:
                  double.infinity,
              child:
                  ElevatedButton(
                onPressed:
                    register,
                child:
                    isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Daftar",
                          ),
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const LoginPage(),
                  ),
                );
              },
              child: const Text(
                "Sudah punya akun? Login",
              ),
            ),
          ],
        ),
      ),
    );
  }
}