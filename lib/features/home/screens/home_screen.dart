import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/routes/app_routes.dart';
import '../controllers/home_controller.dart';
import '../../products/controllers/product_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../data/models/product_model.dart';
import '../../profile/controllers/profile_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCtrl = Get.find<HomeController>();
    final productCtrl = Get.find<ProductController>();
    final cartCtrl = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Search Bar ──────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.search),
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: AppColors.cardBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Row(
                            children: [
                              SizedBox(width: 14),
                              Icon(Icons.search, color: AppColors.textHint, size: 22),
                              SizedBox(width: 10),
                              Text('Search product',
                                  style: TextStyle(color: AppColors.textHint, fontSize: 14)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    _iconButton(Icons.shopping_cart_outlined, () {
                      Get.toNamed(AppRoutes.cart);
                    }, badge: cartCtrl.itemCount > 0 ? cartCtrl.itemCount.toString() : null),
                    const SizedBox(width: 8),
                    _iconButton(Icons.notifications_none_rounded, () {
                      Get.toNamed(AppRoutes.notifications);
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ─── Banner ─────────────────────────
              Obx(() => SizedBox(
                    height: 140,
                    child: PageView.builder(
                      itemCount: homeCtrl.banners.length,
                      onPageChanged: (i) => homeCtrl.currentBannerIndex.value = i,
                      itemBuilder: (_, i) {
                        final b = homeCtrl.banners[i];
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            gradient: AppColors.bannerGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'A Summer Surprise',
                                      style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.8), fontSize: 12),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      b['title'] ?? '',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  )),

              const SizedBox(height: 20),

              // ─── Categories Row ──────────────────
              Obx(() => SizedBox(
                    height: 90,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: homeCtrl.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 16),
                      itemBuilder: (_, i) {
                        final cat = homeCtrl.categories[i];
                        return GestureDetector(
                          onTap: () {
                            productCtrl.selectedCategory.value = cat['name']!;
                            Get.toNamed(AppRoutes.filteredShowMore,
                                arguments: cat['name']);
                          },
                          child: Column(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                    child: Text(cat['icon'] ?? '📦',
                                        style: const TextStyle(fontSize: 26))),
                              ),
                              const SizedBox(height: 8),
                              Text(cat['name'] ?? '',
                                  style: const TextStyle(
                                      fontSize: 12, color: AppColors.textSecondary)),
                            ],
                          ),
                        );
                      },
                    ),
                  )),

              const SizedBox(height: 8),

              // ─── Special For You ────────────────
              _sectionHeader('Special for you', () => Get.toNamed(AppRoutes.showMore)),
              const SizedBox(height: 12),
              Obx(() => SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: homeCtrl.categories.where((c) => c['name'] != 'All').length,
                      separatorBuilder: (_, __) => const SizedBox(width: 14),
                      itemBuilder: (_, i) {
                        final cats =
                            homeCtrl.categories.where((c) => c['name'] != 'All').toList();
                        final cat = cats[i];
                        final count = homeCtrl.getByCategory(cat['name']!).length;
                        return GestureDetector(
                          onTap: () => Get.toNamed(AppRoutes.filteredShowMore,
                              arguments: cat['name']),
                          child: Container(
                            width: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: AppColors.cardBg,
                            ),
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(cat['icon'] ?? '',
                                    style: const TextStyle(fontSize: 28)),
                                const SizedBox(height: 6),
                                Text(cat['name'] ?? '',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600, fontSize: 15)),
                                Text('$count Items',
                                    style: const TextStyle(
                                        color: AppColors.textSecondary, fontSize: 12)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )),

              const SizedBox(height: 24),

              // ─── Popular Products ──────────────
              _sectionHeader('Popular Products', () => Get.toNamed(AppRoutes.showMore)),
              const SizedBox(height: 12),
              Obx(() {
                if (productCtrl.isLoading.value) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  );
                }
                if (productCtrl.products.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Text('No products available', style: TextStyle(color: Colors.grey)),
                    ),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemCount: homeCtrl.products.length,
                    itemBuilder: (_, i) =>
                        _productCard(homeCtrl.products[i], productCtrl),
                  ),
                );
              }),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap, {String? badge}) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: AppColors.textSecondary),
          ),
          if (badge != null)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                width: 18,
                height: 18,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(badge,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, VoidCallback onSeeMore) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          GestureDetector(
            onTap: onSeeMore,
            child: const Text('See More',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _productCard(ProductModel product, ProductController ctrl) {
    return GestureDetector(
      onTap: () {
        ctrl.selectProduct(product);
        Get.toNamed(AppRoutes.productDetail);
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(16)),
                      color: Colors.grey.shade100,
                    ),
                    child: ClipRRect(
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(16)),
                      child: CachedNetworkImage(
                        imageUrl: product.images.first,
                        fit: BoxFit.cover,
                        placeholder: (_, __) =>
                            const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                        errorWidget: (_, __, ___) => const Center(
                          child: Text('🖼️', style: TextStyle(fontSize: 40)),
                        ),
                      ),
                    ),
                  ),
                  // Wishlist
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Obx(() => GestureDetector(
                          onTap: () => ctrl.toggleWishlist(product.id),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              ctrl.isWishlisted(product.id)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 16,
                              color: ctrl.isWishlisted(product.id)
                                  ? AppColors.error
                                  : AppColors.textHint,
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
            // Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    Row(
                      children: [
                        Text(
                          Get.find<ProfileController>().formatPrice(product.price),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                        if (product.hasDiscount) ...[
                          const SizedBox(width: 6),
                          Text(
                            Get.find<ProfileController>().formatPrice(product.originalPrice!),
                            style: const TextStyle(
                              fontSize: 11,
                              decoration: TextDecoration.lineThrough,
                              color: AppColors.textHint,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
