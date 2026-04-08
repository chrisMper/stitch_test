import 'dart:ui';
import 'package:flutter/material.dart';
import 'theme.dart';
import 'detail_screen.dart';
import 'cart_screen.dart';
import 'models.dart';
import 'cart_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Dish> _specials = [
    Dish(
      id: 'pork-curry',
      name: 'Signature Black Pork Curry',
      price: 2400,
      description: 'Slow-cooked for six hours with our proprietary dark roasted spice blend. The peppery tang of goraka cuts through the rich pork belly, a true heritage dish.',
      imagePath: 'assets/images/hero_bowls.png',
      ingredients: ['ROASTED SPICES', 'GORAKA', 'SLOW-COOKED'],
    ),
    Dish(
      id: 'crab-feast',
      name: 'Jaffna Crab Feast',
      price: 4800,
      description: 'A fiery lagoon crab preparation from the north. Infused with drumstick leaves and a complex blend of spices that represent the bold flavors of Jaffna.',
      imagePath: 'assets/images/crab_feast.png',
      ingredients: ['LAGOON CRAB', 'DRUMSTICK LEAVES', 'JAFFNA SPICES'],
    ),
  ];

  static const List<Dish> _classics = [
    Dish(
      id: 'lamprais',
      name: 'Lamprais',
      price: 2200,
      description: 'An aromatic Dutch Burgher influenced rice dish, slow-baked in a banana leaf with frikkadels, eggplant pahi, and seeni sambol.',
      imagePath: 'assets/images/stone_dhal.png',
      ingredients: ['BANANA LEAF', 'DUTCH BURGHER', 'RIICE', 'SAMBOL'],
    ),
    Dish(
      id: 'egg-hoppers',
      name: 'Egg Hoppers',
      price: 800,
      description: 'Crispy bowl-shaped coconut milk crepes with a soft, perfectly steamed egg in the center. Served with lunu miris.',
      imagePath: 'assets/images/egg_hopper.png',
      ingredients: ['COCONUT MILK', 'FERMENTED RICE', 'STEAMED EGG'],
    ),
    Dish(
      id: 'kottu-roti',
      name: 'Kottu Roti',
      price: 1600,
      description: 'The ultimate Sri Lankan street food. Chopped flatbread tossed with vegetables, egg, spices, and your choice of gravy on a hot griddle.',
      imagePath: 'assets/images/stone_dhal.png',
      ingredients: ['GODAMBA ROTI', 'STREET FOOD', 'SPICES'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 24),
                  _buildSectionTitle(context, 'Chef\'s Specials'),
                  const SizedBox(height: 16),
                  _buildCarousel(context),
                  const SizedBox(height: 40),
                  _buildClassicsSection(context),
                ],
              ),
            ),
          ),
          _buildFloatingBottomNav(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'The Spice\n& Stone',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              height: 1.1,
            ),
          ),
          ListenableBuilder(
            listenable: CartController(),
            builder: (context, _) {
              final count = CartController().itemCount;
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined, color: AppTheme.onSurface),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                    },
                  ),
                  if (count > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppTheme.primary,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                        child: Text(
                          '$count',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  Widget _buildCarousel(BuildContext context) {
    return SizedBox(
      height: 380,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: _specials.length,
        separatorBuilder: (context, index) => const SizedBox(width: 24),
        itemBuilder: (context, index) => _buildCarouselCard(context, _specials[index]),
      ),
    );
  }

  Widget _buildCarouselCard(BuildContext context, Dish dish) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(dish: dish)));
      },
      child: Container(
        width: 260,
        decoration: const BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(8),
            bottomLeft: Radius.circular(8),
            bottomRight: Radius.circular(8),
            topLeft: Radius.circular(0),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(
                dish.imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dish.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'EXPLORE',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassicsSection(BuildContext context) {
    return Container(
      color: const Color(0xFFF6F3F2),
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'The Classics',
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),
          const SizedBox(height: 32),
          ..._classics.map((dish) => Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: _buildListItem(context, dish),
          )),
        ],
      ),
    );
  }

  Widget _buildListItem(BuildContext context, Dish dish) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(dish: dish)));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(dish.imagePath, fit: BoxFit.cover),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dish.name, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(dish.formattedPrice, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingBottomNav(BuildContext context) {
    return Positioned(
      bottom: 24,
      left: 32,
      right: 32,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withOpacity(0.8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(Icons.home, isActive: true),
                _buildNavItem(Icons.restaurant_menu),
                _buildNavItem(Icons.person_outline),
                _buildNavItem(Icons.shopping_bag_outlined, onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, {bool isActive = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isActive ? AppTheme.secondary : AppTheme.onSurfaceVariant),
          if (isActive) ...[
            const SizedBox(height: 4),
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: AppTheme.secondary,
                shape: BoxShape.circle,
              ),
            )
          ]
        ],
      ),
    );
  }
}
