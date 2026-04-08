import 'package:flutter/material.dart';
import 'theme.dart';
import 'cart_state.dart';
import 'models.dart';
import 'checkout_success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartController(),
      builder: (context, _) {
        final cart = CartController();
        final items = cart.items;

        return Scaffold(
          backgroundColor: AppTheme.surface,
          appBar: AppBar(
            backgroundColor: AppTheme.surface,
            elevation: 0,
            iconTheme: const IconThemeData(color: AppTheme.primaryContainer),
            title: Text('CART', style: Theme.of(context).textTheme.labelLarge),
            centerTitle: true,
          ),
          body: items.isEmpty ? _buildEmptyState(context) : Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 140),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      child: Text(
                        'Your\nOrder',
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ...items.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: _buildCartItem(context, item),
                    )),
                    const SizedBox(height: 24),
                    _buildOrderSummary(context, cart),
                  ],
                ),
              ),
              _buildCheckoutAction(context, cart),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 64, color: AppTheme.onSurfaceVariant.withOpacity(0.3)),
          const SizedBox(height: 24),
          Text('Your cart is empty', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('BACK TO MENU', style: TextStyle(letterSpacing: 2, color: AppTheme.primary)),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, CartItem item) {
    return Container(
      color: const Color(0xFFFFFFFF),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(item.dish.imagePath, fit: BoxFit.cover),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.dish.name, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(item.dish.formattedPrice, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('x${item.quantity}', style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                color: AppTheme.primary,
              )),
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.delete_outline, size: 20, color: AppTheme.onSurfaceVariant),
                onPressed: () => CartController().removeItem(item.dish.id),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartController cart) {
    final formattedSubtotal = 'LKR ${cart.subtotal.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => "${m[1]},")}';
    final formattedDelivery = 'LKR ${cart.deliveryFee.toStringAsFixed(0)}';
    final formattedTotal = 'LKR ${cart.total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => "${m[1]},")}';

    return Container(
      color: AppTheme.surfaceContainerLow,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Subtotal', style: Theme.of(context).textTheme.bodyLarge),
              Text(formattedSubtotal, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Delivery', style: Theme.of(context).textTheme.bodyLarge),
              Text(formattedDelivery, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 24)),
              Text(formattedTotal, style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppTheme.primary,
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutAction(BuildContext context, CartController cart) {
    final formattedTotal = 'LKR ${cart.total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => "${m[1]},")}';

    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        color: AppTheme.surface,
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        child: GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutSuccessScreen()));
            cart.clearCart();
          },
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryContainer],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              'CHECKOUT - $formattedTotal',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.white,
                letterSpacing: 2,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
