import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'auth_service.dart';
import 'firestore_service.dart';
import 'register_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState
    extends State<ProfilePage> {

  final AuthService authService =
      AuthService();

  final FirestoreService
      firestoreService =
      FirestoreService();

  final User? currentUser =
      FirebaseAuth.instance.currentUser;

  Future<void> logout() async {

    await authService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const RegisterPage(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return FutureBuilder(
      future:
          firestoreService.getUser(
        currentUser!.uid,
      ),
      builder: (context, snapshot) {

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child:
                  CircularProgressIndicator(),
            ),
          );
        }

        Map<String, dynamic> user =
            snapshot.data!.data()
                as Map<String,
                    dynamic>;

        return Scaffold(
          appBar: AppBar(
            title:
                const Text("Profile"),
          ),
          body: Padding(
            padding:
                const EdgeInsets.all(
                    20),
            child: Column(
              children: [

                const CircleAvatar(
                  radius: 60,
                  child: Icon(
                    Icons.person,
                    size: 60,
                  ),
                ),

                const SizedBox(
                    height: 20),

                Text(
                  user["nama"],
                  style:
                      const TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                    height: 10),

                Text(
                  user["email"],
                ),

                const SizedBox(
                    height: 10),

                Text(
                  "@${user["instagram"]}",
                ),

                const SizedBox(
                    height: 30),

                SizedBox(
                  width:
                      double.infinity,
                  child:
                      ElevatedButton(
                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          Colors.red,
                    ),
                    onPressed:
                        logout,
                    child:
                        const Text(
                      "Log Out",
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}