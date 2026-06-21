import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'article_model.dart';
import 'firestore_service.dart';

class DetailPage extends StatefulWidget {
  final ArticleModel article;

  const DetailPage({
    super.key,
    required this.article,
  });

  @override
  State<DetailPage> createState() =>
      _DetailPageState();
}

class _DetailPageState
    extends State<DetailPage> {
  bool isFavorite = false;

  final FirestoreService
      firestoreService =
      FirestoreService();

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final user =
        FirebaseAuth.instance.currentUser;

    if (user == null) return;

    bool result =
        await firestoreService
            .isFavorite(
      uid: user.uid,
      articleId:
          widget.article.id.toString(),
    );

    setState(() {
      isFavorite = result;
    });
  }

  Future<void> toggleFavorite() async {
    final user =
        FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Silakan login terlebih dahulu",
          ),
        ),
      );
      return;
    }

    try {
      if (isFavorite) {
        await firestoreService
            .removeFavorite(
          uid: user.uid,
          articleId:
              widget.article.id.toString(),
        );

        setState(() {
          isFavorite = false;
        });

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              "Dihapus dari Favorite",
            ),
          ),
        );
      } else {
        await firestoreService
            .addFavorite(
          uid: user.uid,
          articleId:
              widget.article.id.toString(),
          title:
              widget.article.title,
          imageUrl:
              widget.article.imageUrl,
          newsSite:
              widget.article.newsSite,
        );

        setState(() {
          isFavorite = true;
        });

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              "Ditambahkan ke Favorite",
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Artikel",
        ),
        centerTitle: true,

        actions: [
          IconButton(
            onPressed:
                toggleFavorite,
            icon: Icon(
              isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
              size: 30,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            // FOTO BERITA BESAR
            Image.network(
              widget.article.imageUrl,
              width:
                  double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder:
                  (
                    context,
                    error,
                    stackTrace,
                  ) {
                return Container(
                  width:
                      double.infinity,
                  height: 300,
                  color:
                      Colors.grey[300],
                  child:
                      const Center(
                    child: Icon(
                      Icons.image,
                      size: 80,
                    ),
                  ),
                );
              },
            ),

            Padding(
              padding:
                  const EdgeInsets.all(
                16,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [

                  // JUDUL
                  Text(
                    widget.article.title,
                    style:
                        const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  // MEDIA PENERBIT
                  Text(
                    widget
                        .article
                        .newsSite,
                    style:
                        TextStyle(
                      fontSize: 16,
                      color: Colors
                          .grey[700],
                      fontWeight:
                          FontWeight
                              .w500,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Divider(),

                  const SizedBox(
                    height: 20,
                  ),

                  // SUMMARY
                  Text(
                    widget
                        .article
                        .summary,
                    textAlign:
                        TextAlign
                            .justify,
                    style:
                        const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}