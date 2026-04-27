import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../mock/mock_data.dart';

class FirestoreSeeder {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Seeds the Firestore 'products' collection with all mock products.
  /// This is idempotent — running it again simply overwrites with the same data.
  /// Should only be called once during development, then removed.
  static Future<void> seedProducts() async {
    if (!kDebugMode) return; // Safety: never run in production

    debugPrint('🌱 [Seeder] Starting product seed...');
    final batch = _firestore.batch();

    for (final product in MockData.products) {
      final ref = _firestore.collection('products').doc(product.id);
      batch.set(ref, product.toJson());
    }

    await batch.commit();
    debugPrint('🌱 [Seeder] ✅ Seeded ${MockData.products.length} products to Firestore.');
  }

  /// Seeds the Firestore 'categories' (as a config document) if needed.
  /// Categories are simple enough to keep in mock, but this gives you
  /// the option to manage them remotely later.
  static Future<void> seedCategories() async {
    if (!kDebugMode) return;

    debugPrint('🌱 [Seeder] Starting category seed...');
    await _firestore.collection('config').doc('categories').set({
      'items': MockData.categories,
    });
    debugPrint('🌱 [Seeder] ✅ Seeded ${MockData.categories.length} categories.');
  }
}
