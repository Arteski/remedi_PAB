import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'firestore_service.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() =>
      _FavoritePageState();
}

class _FavoritePageState
    extends State<FavoritePage> {

  final FirestoreService
      firestoreService =
      FirestoreService();

  final User? currentUser =
      FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite"),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService
            .getFavorites(
          currentUser!.uid,
        ),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child:
                  Text("Belum ada favorite"),
            );
          }

          var favorites =
              snapshot.data!.docs;

          return ListView.builder(
            itemCount:
                favorites.length,
            itemBuilder:
                (context, index) {

              var item =
                  favorites[index];

              return Card(
                child: ListTile(
                  leading: Image.network(
                    item["imageUrl"],
                    width: 60,
                    errorBuilder:
                        (_, __, ___) =>
                            const Icon(
                      Icons.image,
                    ),
                  ),
                  title: Text(
                    item["title"],
                  ),
                  subtitle: Text(
                    item["newsSite"],
                  ),
                  trailing:
                      IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color:
                          Colors.red,
                    ),
                    onPressed: () {
                      firestoreService
                          .removeFavorite(
                        uid:
                            currentUser!
                                .uid,
                        articleId:
                            item[
                                "articleId"],
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}