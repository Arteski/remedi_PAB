import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  // ======================
  // USER
  // ======================

  Future<void> saveUser({
    required String uid,
    required String nama,
    required String email,
    required String instagram,
  }) async {
    await firestore
        .collection("users")
        .doc(uid)
        .set({
      "uid": uid,
      "nama": nama,
      "email": email,
      "instagram": instagram,
      "createdAt":
          FieldValue.serverTimestamp(),
    });
  }

  Future<DocumentSnapshot> getUser(
    String uid,
  ) async {
    return await firestore
        .collection("users")
        .doc(uid)
        .get();
  }

  // ======================
  // FAVORITE
  // ======================

  Future<void> addFavorite({
    required String uid,
    required String articleId,
    required String title,
    required String imageUrl,
    required String newsSite,
  }) async {
    await firestore
        .collection("users")
        .doc(uid)
        .collection("favorites")
        .doc(articleId)
        .set({
      "articleId": articleId,
      "title": title,
      "imageUrl": imageUrl,
      "newsSite": newsSite,
      "createdAt":
          FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFavorite({
    required String uid,
    required String articleId,
  }) async {
    await firestore
        .collection("users")
        .doc(uid)
        .collection("favorites")
        .doc(articleId)
        .delete();
  }

  Stream<QuerySnapshot> getFavorites(
    String uid,
  ) {
    return firestore
        .collection("users")
        .doc(uid)
        .collection("favorites")
        .orderBy(
          "createdAt",
          descending: true,
        )
        .snapshots();
  }

  Future<bool> isFavorite({
    required String uid,
    required String articleId,
  }) async {
    final doc =
        await firestore
            .collection("users")
            .doc(uid)
            .collection("favorites")
            .doc(articleId)
            .get();

    return doc.exists;
  }
}