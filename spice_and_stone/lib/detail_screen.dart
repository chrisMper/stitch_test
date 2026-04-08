import 'package:flutter/material.dart';
import 'theme.dart';
import 'cart_screen.dart';
import 'models.dart';
import 'cart_state.dart';

class DetailScreen extends StatefulWidget {
  final Dish dish;
  const DetailScreen({super.key, required this.dish});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _quantity = 1;

  void _increment() => setState(() => _quantity++);
  void _decrement() {
    if (_quantity > 1) setState(() => _quantity--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildHero(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.dish.name.replaceFirst(' ', '\n'),
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.dish.formattedPrice,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontFamily: 'Noto Serif',
                          color: AppTheme.primary,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.dish.ingredients.map((ing) => _buildIngredientChip(context, ing)).toList(),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        widget.dish.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 120), // padding for bottom bar
                    ],
                  ),
                ),
              ),
            ],
          ),
          _buildBottomAction(context),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 400.0,
      floating: false,
      pinned: true,
      backgroundColor: AppTheme.surface,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppTheme.primaryContainer),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: widget.dish.id,
          child: Image.asset(
            widget.dish.imagePath,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildIngredientChip(BuildContext context, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE4E2E1), // surface-variant
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: const Color(0xFF5A413C),
        ),
      ),
    );
  }

  Widget _buildBottomAction(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 32),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          boxShadow: [
            BoxShadow(
              color: AppTheme.onSurface.withOpacity(0.06),
              blurRadius: 32,
              spreadRadius: -4,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF6F3F2),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _decrement,
                    child: const Icon(Icons.remove, size: 20, color: AppTheme.onSurfaceVariant),
                  ),
                  const SizedBox(width: 16),
                  Text('$_quantity', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: _increment,
                    child: const Icon(Icons.add, size: 20, color: AppTheme.onSurface),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  CartController().addItem(widget.dish, _quantity);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Added $_quantity ${widget.dish.name} to cart'),
                      duration: const Duration(seconds: 2),
                      action: SnackBarAction(
                        label: 'VIEW CART',
                        onPressed: () {
                           Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.primaryContainer],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'ADD TO CART',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
