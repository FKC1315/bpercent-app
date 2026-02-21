import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import '../models/product.dart';
import '../services/sale_service.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  String _formatPrice(double price) {
    return '${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]} ')} FCFA';
  }

  double _calculateCommission() {
    final margin = product.price * (product.marginRate / 100);
    return margin * 0.10;
  }

  String _generateAffiliateLink() {
    final userId = FirebaseAuth.instance.currentUser?.uid ?? 'unknown';
    return 'https://bpercent.app/product/${product.id}?ref=$userId';
  }

  void _shareLink(BuildContext context) {
    final link = _generateAffiliateLink();
    final commission = _formatPrice(_calculateCommission());

    Share.share(
      '🔥 ${product.name}\n\n'
      '💰 Prix: ${_formatPrice(product.price)}\n'
      '✨ Tu gagnes $commission si tu achètes via mon lien !\n\n'
      '👉 $link\n\n'
      'Powered by B-Percent',
      subject: product.name,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lien copié et prêt à partager ! 🎉'),
        backgroundColor: Color(0xFFF5C400),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final commission = _calculateCommission();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Détail produit',
          style: TextStyle(
            color: Color(0xFFF5C400),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image produit
            Container(
              width: double.infinity,
              height: 300,
              color: Theme.of(context).cardColor,
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => const Center(
                  child: Icon(
                    Icons.computer,
                    size: 80,
                    color: Color(0xFFF5C400),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Catégorie
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5C400).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: const Color(0xFFF5C400),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      product.category,
                      style: const TextStyle(
                        color: Color(0xFFF5C400),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Nom produit
                  Text(
                    product.name,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Prix
                  Row(
                    children: [
                      const Icon(
                        Icons.monetization_on,
                        color: Color(0xFFF5C400),
                        size: 28,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatPrice(product.price),
                        style: const TextStyle(
                          color: Color(0xFFF5C400),
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Card commission
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF5C400), Color(0xFFE6B800)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          '💰 Ta commission potentielle',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatPrice(commission),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Marge: ${product.marginRate.toStringAsFixed(0)}% · Commission: 10% de la marge',
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Description
                  Text(
                    'Description',
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Stock
                  Row(
                    children: [
                      Icon(
                        product.stock > 5
                            ? Icons.check_circle
                            : Icons.warning_amber_rounded,
                        color: product.stock > 5 ? Colors.green : Colors.orange,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        product.stock > 5
                            ? 'En stock (${product.stock} unités)'
                            : 'Stock limité (${product.stock} unités)',
                        style: TextStyle(
                          color: product.stock > 5
                              ? Colors.green
                              : Colors.orange,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Bouton générer lien
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: () => _shareLink(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF5C400),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.share, size: 22),
                      label: const Text(
                        'Générer mon lien d\'affiliation',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Bouton simuler vente
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final userId = FirebaseAuth.instance.currentUser?.uid;
                        if (userId != null) {
                          final margin =
                              product.price * (product.marginRate / 100);
                          await SaleService().createSale(
                            referentId: userId,
                            productId: product.id,
                            productName: product.name,
                            saleAmount: product.price,
                            margin: margin,
                          );

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('✅ Vente simulée avec succès !'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.green,
                        side: const BorderSide(color: Colors.green, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.science, size: 20),
                      label: const Text(
                        '🧪 Simuler une vente (test)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
