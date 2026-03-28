import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/models/review_model.dart';
import '../../orders/controllers/order_controller.dart';
import '../../products/controllers/product_controller.dart';

class AddReviewScreen extends StatefulWidget {
  const AddReviewScreen({super.key});

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  double _rating = 5.0;
  final _commentCtrl = TextEditingController();

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orderCtrl = Get.find<OrderController>();
    final order = orderCtrl.selectedOrder.value;

    return Scaffold(
      appBar: AppBar(title: const Text('Write a Review')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('How was your experience?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            const Text('Rate the product you received',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 24),

            // Stars
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (i) {
                  return GestureDetector(
                    onTap: () => setState(() => _rating = i + 1.0),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        i < _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                        color: AppColors.warning,
                        size: 40,
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text('${_rating.toInt()}/5',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 28),

            TextFormField(
              controller: _commentCtrl,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Your review',
                hintText: 'Tell us what you think about the product...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (order != null && order.items.isNotEmpty) {
                    final review = ReviewModel(
                      id: const Uuid().v4(),
                      userId: 'u1',
                      userName: 'John Doe',
                      productId: order.items.first.product.id,
                      rating: _rating,
                      comment: _commentCtrl.text.trim(),
                      createdAt: DateTime.now(),
                    );
                    orderCtrl.addReview(review);
                    if (Get.isRegistered<ProductController>()) {
                      Get.find<ProductController>().addReview(review);
                    }
                  }
                  Get.back();
                  Get.snackbar('Review Submitted ⭐', 'Thank you for your feedback!',
                      snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(12));
                },
                child: const Text('Submit Review'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
