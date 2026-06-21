import 'package:flutter/material.dart';

import 'home_page.dart';

class WelcomePage
    extends StatelessWidget {
  const WelcomePage(
      {super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Image.network(
              "https://images.unsplash.com/photo-1504711434969-e33886168f5c",
              height: 250,
            ),

            const SizedBox(height: 30),

            const Text(
              "Welcome to SpaceNews Core Application",
              textAlign:
                  TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width:
                  double.infinity,
              child:
                  ElevatedButton(
                onPressed: () {

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const HomePage(),
                    ),
                  );
                },
                child: const Text(
                  "Get Started",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}