import 'package:cloud_firestore/cloud_firestore.dart';

class SaleService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createSale({
    required String referentId,
    required String productId,
    required String productName,
    required double saleAmount,
    required double margin,
  }) async {
    final commission = margin * 0.10; // 10% de la marge

    // Créer la vente
    final saleRef = await _firestore.collection('sales').add({
      'referentId': referentId,
      'productId': productId,
      'productName': productName,
      'saleAmount': saleAmount,
      'margin': margin,
      'commission': commission,
      'status': 'validated', // Pour le moment, on valide directement
      'createdAt': Timestamp.now(),
    });

    // Ajouter la commission au portefeuille
    final userRef = _firestore.collection('users').doc(referentId);
    await _firestore.runTransaction((transaction) async {
      final userDoc = await transaction.get(userRef);
      final currentBalance = (userDoc.data()?['walletBalance'] ?? 0.0)
          .toDouble();
      transaction.update(userRef, {
        'walletBalance': currentBalance + commission,
      });
    });

    // Créer une transaction dans l'historique
    await _firestore.collection('wallet_transactions').add({
      'userId': referentId,
      'saleId': saleRef.id,
      'amount': commission,
      'type': 'credit',
      'description': 'Commission sur $productName',
      'createdAt': Timestamp.now(),
    });
  }
}
