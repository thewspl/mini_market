import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';
import '../core/constants/app_strings.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import 'cart_view.dart';
class ProductDetailView extends StatelessWidget {
  final Product product;
  const ProductDetailView({super.key, required this.product});
  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final isInCart = cartProvider.isInCart(product.id);
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: screenWidth * 0.85,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: _BackButton(context: context),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartView()),
                    );
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surface.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.shopping_bag_outlined,
                          color: AppColors.textPrimary,
                          size: 20,
                        ),
                        if (cartProvider.totalQuantity > 0)
                          Positioned(
                            top: 4,
                            right: 4,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: const BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '${cartProvider.totalQuantity}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.background,
                child: Hero(
                  tag: 'product_image_${product.id}',
                  child: Image.network(
                    product.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                          color: AppColors.textTertiary,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 64,
                          color: AppColors.textTertiary,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product.name, style: AppStyles.heading1),
                              const SizedBox(height: 4),
                              Text(product.tagline, style: AppStyles.tagline),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(product.price, style: AppStyles.priceLarge),
                      ],
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      AppStrings.description,
                      style: AppStyles.heading3,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product.description,
                      style: AppStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 28),
                    if (product.specs.entries.isNotEmpty) ...[
                      const Text(
                        AppStrings.specifications,
                        style: AppStyles.heading3,
                      ),
                      const SizedBox(height: 12),
                      _SpecsGrid(specs: product.specs),
                    ],
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
          24,
          12,
          24,
          MediaQuery.of(context).padding.bottom + 12,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SizedBox(
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {
              cartProvider.addToCart(product);
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product.name} sepete eklendi!'),
                  duration: const Duration(seconds: 1),
                  action: SnackBarAction(
                    label: 'Sepete Git',
                    textColor: Colors.white,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartView()),
                      );
                    },
                  ),
                ),
              );
            },
            icon: Icon(
              isInCart ? Icons.check_rounded : Icons.shopping_bag_outlined,
              size: 22,
            ),
            label: Text(
              isInCart
                  ? 'Sepette (${cartProvider.getQuantity(product.id)})'
                  : AppStrings.addToCart,
              style: AppStyles.buttonText,
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isInCart ? AppColors.success : AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class _BackButton extends StatelessWidget {
  final BuildContext context;
  const _BackButton({required this.context});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.9),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
            size: 18,
          ),
        ),
      ),
    );
  }
}
class _SpecsGrid extends StatelessWidget {
  final ProductSpecs specs;
  const _SpecsGrid({required this.specs});
  String _translateKey(String key) {
    const translations = {
      'chip': 'İşlemci',
      'material': 'Malzeme',
      'camera': 'Kamera',
      'display': 'Ekran',
      'battery': 'Batarya',
      'weight': 'Ağırlık',
      'design': 'Tasarım',
      'screen': 'Ekran',
      'pencil': 'Kalem',
      'connectivity': 'Bağlantı',
      'case': 'Kasa',
      'brightness': 'Parlaklık',
      'gps': 'GPS',
      'feature': 'Özellik',
      'carbon': 'Karbon',
      'os': 'İşletim Sistemi',
      'control': 'Kontrol',
      'audio': 'Ses',
      'driver': 'Sürücü',
      'cancellation': 'Gürültü Engelleme',
      'materials': 'Malzeme',
      'home': 'Akıllı Ev',
      'sensing': 'Algılama',
      'size': 'Boyut',
      'colors': 'Renkler',
      'ports': 'Bağlantı Noktaları',
      'id': 'Biyometrik',
    };
    return translations[key.toLowerCase()] ?? key;
  }
  @override
  Widget build(BuildContext context) {
    final entries = specs.entries.entries.toList();
    return Row(
      children: entries.map((entry) {
        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            margin: EdgeInsets.only(
              right: entries.last.key == entry.key ? 0 : 8,
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  entry.value,
                  style: AppStyles.specValue,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  _translateKey(entry.key),
                  style: AppStyles.specLabel,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
