import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_styles.dart';
import '../core/constants/app_strings.dart';
import '../components/cart_item_tile.dart';
import '../providers/cart_provider.dart';
class CartView extends StatelessWidget {
  const CartView({super.key});
  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final items = cartProvider.items;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary,
              size: 20,
            ),
          ),
        ),
        title: const Text(
          AppStrings.cart,
          style: AppStyles.heading2,
        ),
        centerTitle: false,
        actions: [
          if (items.isNotEmpty)
            IconButton(
              onPressed: () {
                _showClearCartDialog(context, cartProvider);
              },
              icon: const Icon(
                Icons.delete_sweep_outlined,
                color: AppColors.textSecondary,
              ),
            ),
        ],
      ),
      body: items.isEmpty ? _buildEmptyCart(context) : _buildCartList(context),
      bottomNavigationBar:
          items.isNotEmpty ? _buildBottomBar(context, cartProvider) : null,
    );
  }
  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.inputFill,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 56,
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              AppStrings.cartEmpty,
              style: AppStyles.heading2,
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.cartEmptySubtitle,
              style: AppStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(AppStrings.startShopping),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildCartList(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final items = cartProvider.items;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        return CartItemTile(
          cartItem: item,
          onIncrement: () {
            cartProvider.updateQuantity(
              item.product.id,
              item.quantity + 1,
            );
          },
          onDecrement: () {
            if (item.quantity > 1) {
              cartProvider.updateQuantity(
                item.product.id,
                item.quantity - 1,
              );
            } else {
              cartProvider.removeFromCart(item.product.id);
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${item.product.name} sepetten kaldırıldı'),
                  duration: const Duration(seconds: 2),
                ),
              );
            }
          },
          onRemove: () {
            cartProvider.removeFromCart(item.product.id);
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${item.product.name} sepetten kaldırıldı'),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        );
      },
    );
  }
  Widget _buildBottomBar(BuildContext context, CartProvider cartProvider) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        24,
        16,
        24,
        MediaQuery.of(context).padding.bottom + 16,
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
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${cartProvider.totalQuantity} ürün',
                    style: AppStyles.bodyMedium,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Text(
                        '${AppStrings.total}: ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        cartProvider.formattedTotalPrice,
                        style: AppStyles.priceLarge,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                _showCheckoutDialog(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                AppStrings.checkout,
                style: AppStyles.buttonText,
              ),
            ),
          ),
        ],
      ),
    );
  }
  void _showClearCartDialog(BuildContext context, CartProvider cartProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sepeti Temizle'),
        content: const Text('Sepetteki tüm ürünler kaldırılacak. Emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'İptal',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              cartProvider.clearCart();
              Navigator.pop(context);
            },
            child: const Text(
              'Temizle',
              style: TextStyle(color: AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }
  void _showCheckoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(
          Icons.check_circle_outline_rounded,
          color: AppColors.success,
          size: 56,
        ),
        title: const Text('Teşekkürler!'),
        content: const Text(
          'Siparişiniz başarıyla alındı.\nBu bir demo uygulamasıdır.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<CartProvider>().clearCart();
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
}
