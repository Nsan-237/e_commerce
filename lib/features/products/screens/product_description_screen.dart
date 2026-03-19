import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../../../app/theme/app_colors.dart';

class ProductDescriptionScreen extends StatelessWidget {
  const ProductDescriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Get.find<ProductController>().selectedProduct.value;
    if (product == null) return const Scaffold(body: Center(child: Text('No product')));

    return Scaffold(
      appBar: AppBar(title: const Text('Product Description')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('Brand: ${product.brand}',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 20),
            const Text('Description',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(product.description,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 14, height: 1.7)),
            const SizedBox(height: 24),
            if (product.sizes.isNotEmpty) ...[
              const Text('Available Sizes',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: product.sizes
                    .map((s) => Chip(
                          label: Text(s),
                          backgroundColor: AppColors.cardBg,
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),
            ],
            if (product.colors.isNotEmpty) ...[
              const Text('Available Colors',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: product.colors.map((c) {
                  final color = Color(int.parse(c.replaceFirst('#', '0xFF')));
                  return Container(
                    margin: const EdgeInsets.only(right: 10),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border),
                    ),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                const Icon(Icons.star_rounded, color: AppColors.warning, size: 20),
                const SizedBox(width: 4),
                Text('${product.rating}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(width: 4),
                Text('(${product.reviewCount} reviews)',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
