import '../models/product_model.dart';
import '../models/review_model.dart';
import '../models/address_model.dart';

class MockData {
  // ─── Categories ──────────────────────────────────────────────
  static const List<Map<String, String>> categories = [
    {'name': 'All', 'icon': '🛍️'},
    {'name': 'Men', 'icon': '👔'},
    {'name': 'Women', 'icon': '👗'},
    {'name': 'Kids', 'icon': '🧸'},
    {'name': 'Electronics', 'icon': '📱'},
    {'name': 'Shoes', 'icon': '👟'},
    {'name': 'Bags', 'icon': '👜'},
    {'name': 'Jewelry', 'icon': '💍'},
    {'name': 'Beauty', 'icon': '💄'},
    {'name': 'Sports', 'icon': '⚽'},
  ];

  // ─── Products ─────────────────────────────────────────────────
  static final List<ProductModel> products = [
    // Men's
    ProductModel(
      id: 'p1',
      name: 'Classic Oxford Shirt',
      category: 'Men',
      brand: 'Ralph Lauren',
      description:
          'A timeless oxford shirt crafted from premium 100% cotton. Perfect for both casual and formal occasions. Featuring button-down collar and chest pocket.',
      price: 49.99,
      originalPrice: 79.99,
      rating: 4.7,
      reviewCount: 128,
      images: [
        'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600',
        'https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?w=600',
      ],
      sizes: ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
      colors: ['#FFFFFF', '#87CEEB', '#000000', '#FF6584'],
      isFeatured: true,
      isNew: false,
    ),
    ProductModel(
      id: 'p2',
      name: 'Slim Fit Chinos',
      category: 'Men',
      brand: 'Zara',
      description:
          'Modern slim-fit chinos made from stretch cotton. Versatile, comfortable, and stylish. Perfect for work or weekend wear.',
      price: 59.99,
      originalPrice: 89.99,
      rating: 4.5,
      reviewCount: 84,
      images: [
        'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=600',
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=600',
      ],
      sizes: ['28', '30', '32', '34', '36'],
      colors: ['#2F4F4F', '#8B7355', '#000080', '#000000'],
      isFeatured: true,
      isNew: true,
    ),
    ProductModel(
      id: 'p3',
      name: 'Leather Biker Jacket',
      category: 'Men',
      brand: 'AllSaints',
      description:
          'Genuine leather biker jacket with asymmetric zip and multiple pocket details. Slim-fit cut for a sharp silhouette.',
      price: 199.99,
      originalPrice: 299.99,
      rating: 4.9,
      reviewCount: 211,
      images: [
        'https://images.unsplash.com/photo-1521223890158-f9f7c3d5d504?w=600',
        'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600',
      ],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['#000000', '#8B4513'],
      isFeatured: false,
      isNew: false,
      stock: 5,
    ),
    // Women's
    ProductModel(
      id: 'p4',
      name: 'Floral Wrap Dress',
      category: 'Women',
      brand: 'H&M',
      description:
          'An elegant wrap dress with a vibrant floral print. V-neckline, adjustable waist tie, and a flowing midi length. Perfect for brunch or summer events.',
      price: 39.99,
      originalPrice: 59.99,
      rating: 4.6,
      reviewCount: 173,
      images: [
        'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600',
        'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=600',
      ],
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['#FFB6C1', '#98FB98', '#DDA0DD'],
      isFeatured: true,
      isNew: true,
    ),
    ProductModel(
      id: 'p5',
      name: 'High-Waist Yoga Pants',
      category: 'Women',
      brand: 'Lululemon',
      description:
          'Ultra-soft high-waist yoga pants with four-way stretch fabric. Moisture-wicking and fade-resistant. Features hidden waistband pocket.',
      price: 79.99,
      originalPrice: 120.00,
      rating: 4.8,
      reviewCount: 342,
      images: [
        'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600',
        'https://images.unsplash.com/photo-1538805060514-97d9cc17730c?w=600',
      ],
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['#000000', '#808080', '#800080', '#000080'],
      isFeatured: true,
    ),
    ProductModel(
      id: 'p6',
      name: 'Cashmere Turtleneck',
      category: 'Women',
      brand: 'COS',
      description:
          'Luxuriously soft cashmere turtleneck. Relaxed-fit silhouette with ribbed knit texture. Perfect layering piece for colder months.',
      price: 149.99,
      originalPrice: 200.00,
      rating: 4.7,
      reviewCount: 89,
      images: [
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=600',
        'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=600',
      ],
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['#F5F5DC', '#808080', '#000000', '#8B0000'],
      isNew: true,
    ),
    // Electronics
    ProductModel(
      id: 'p7',
      name: 'Wireless Pro Earbuds',
      category: 'Electronics',
      brand: 'Sony',
      description:
          'Industry-leading noise cancellation. Up to 30h battery life. Quick charge — 10 min charge = 60 min play. IPX4 splash-proof. Crystal-clear voice calls.',
      price: 149.99,
      originalPrice: 229.99,
      rating: 4.9,
      reviewCount: 512,
      images: [
        'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?w=600',
        'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600',
      ],
      sizes: [],
      colors: ['#000000', '#FFFFFF', '#4169E1'],
      isFeatured: true,
      isNew: true,
    ),
    ProductModel(
      id: 'p8',
      name: 'Smart Watch Series X',
      category: 'Electronics',
      brand: 'Apple',
      description:
          'Advanced health monitoring with ECG, blood oxygen, and sleep tracking. Always-on Retina display. GPS + 4G LTE. 18h battery life. Water resistant to 50m.',
      price: 399.99,
      rating: 4.8,
      reviewCount: 876,
      images: [
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600',
        'https://images.unsplash.com/photo-1544117519-31a4b719223d?w=600',
      ],
      sizes: ['38mm', '42mm', '44mm'],
      colors: ['#C0C0C0', '#000000', '#B22222'],
      isFeatured: true,
    ),
    // Shoes
    ProductModel(
      id: 'p9',
      name: 'Air Cushion Sneakers',
      category: 'Shoes',
      brand: 'Nike',
      description:
          'Lightweight and breathable mesh upper. Nike Air cushioning for all-day comfort. Rubber outsole for traction. Available in multiple colorways.',
      price: 109.99,
      originalPrice: 149.99,
      rating: 4.6,
      reviewCount: 298,
      images: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600',
        'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=600',
      ],
      sizes: ['7', '8', '9', '10', '11', '12'],
      colors: ['#FFFFFF', '#000000', '#FF6347'],
      isFeatured: true,
    ),
    ProductModel(
      id: 'p10',
      name: 'Chelsea Leather Boots',
      category: 'Shoes',
      brand: 'Dr. Martens',
      description:
          'Classic Chelsea boots in smooth leather with elastic side panels. Air-cushioned sole for comfort. Welt-stitched for durability. Iconic yellow stitch.',
      price: 159.99,
      rating: 4.7,
      reviewCount: 145,
      images: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600',
        'https://images.unsplash.com/photo-1544966503-7cc5ac882d5d?w=600',
      ],
      sizes: ['6', '7', '8', '9', '10', '11'],
      colors: ['#000000', '#8B4513'],
      isNew: true,
    ),
    // Bags
    ProductModel(
      id: 'p11',
      name: 'Mini Crossbody Bag',
      category: 'Bags',
      brand: 'Coach',
      description:
          'Compact pebbled leather crossbody bag with adjustable strap. Zip closure with interior slip pocket. Fits phone, cards, and essentials.',
      price: 89.99,
      originalPrice: 149.99,
      rating: 4.5,
      reviewCount: 93,
      images: [
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600',
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600',
      ],
      sizes: [],
      colors: ['#000000', '#8B4513', '#FF69B4', '#FFFFFF'],
      isFeatured: false,
      isNew: true,
    ),
    // Kids
    ProductModel(
      id: 'p12',
      name: 'Kids Dinosaur Hoodie',
      category: 'Kids',
      brand: 'Gap Kids',
      description:
          'Soft and cozy fleece hoodie featuring fun dinosaur embroidery. Kangaroo pocket. Machine washable. Fun for school or weekends.',
      price: 29.99,
      originalPrice: 44.99,
      rating: 4.4,
      reviewCount: 57,
      images: [
        'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600',
      ],
      sizes: ['2T', '3T', '4T', '5', '6', '7'],
      colors: ['#228B22', '#4169E1', '#FF4500'],
      isNew: true,
    ),
  ];

  // ─── Banners ──────────────────────────────────────────────────
  static const List<Map<String, String>> banners = [
    {
      'title': 'Summer Sale 🔥',
      'subtitle': 'Up to 50% off',
      'image': 'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=800',
      'color': '#FF6584',
    },
    {
      'title': 'New Collection',
      'subtitle': 'Explore Now →',
      'image': 'https://images.unsplash.com/photo-1445205170230-053b83016050?w=800',
      'color': '#6C63FF',
    },
    {
      'title': 'Flash Deals ⚡',
      'subtitle': 'Today Only',
      'image': 'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=800',
      'color': '#F59E0B',
    },
  ];

  // ─── Reviews ─────────────────────────────────────────────────
  static final List<ReviewModel> reviews = [
    ReviewModel(
      id: 'r1',
      userId: 'u1',
      userName: 'Sarah M.',
      productId: 'p1',
      rating: 5.0,
      comment:
          'Absolutely love this product! The quality exceeded my expectations. Will definitely buy again!',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    ReviewModel(
      id: 'r2',
      userId: 'u2',
      userName: 'David K.',
      productId: 'p1',
      rating: 4.0,
      comment:
          'Great quality and fast delivery. Sizing runs a bit small, I recommend going one size up.',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    ReviewModel(
      id: 'r3',
      userId: 'u3',
      userName: 'Emma L.',
      productId: 'p1',
      rating: 5.0,
      comment: 'Perfect fit and looks exactly like the picture. Very happy with my purchase.',
      createdAt: DateTime.now().subtract(const Duration(days: 17)),
    ),
    ReviewModel(
      id: 'r4',
      userId: 'u4',
      userName: 'Alex P.',
      productId: 'p1',
      rating: 4.5,
      comment: 'Solid product. Material feels premium. Customer service was great too.',
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
    ),
  ];

  // ─── Addresses ───────────────────────────────────────────────
  static final List<AddressModel> addresses = [
    AddressModel(
      id: 'a1',
      label: 'Home',
      fullName: 'John Doe',
      phone: '+234 80 1234 5678',
      addressLine1: '12 Marina Road',
      city: 'Lagos',
      state: 'Lagos State',
      zipCode: '100001',
      isDefault: true,
    ),
    AddressModel(
      id: 'a2',
      label: 'Work',
      fullName: 'John Doe',
      phone: '+234 80 1234 5678',
      addressLine1: '5 Victoria Island',
      addressLine2: 'Floor 3, Suite 302',
      city: 'Lagos',
      state: 'Lagos State',
      zipCode: '101001',
      isDefault: false,
    ),
  ];
}
