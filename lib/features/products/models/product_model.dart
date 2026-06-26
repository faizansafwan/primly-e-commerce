class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String category;
  final bool isFeatured;
  final List<String> sizes;
  final List<String> colors;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.category,
    this.isFeatured = false,
    this.sizes = const ['S', 'M', 'L', 'XL'],
    this.colors = const ['#1A5333', '#D2B48C', '#000000', '#FFFFFF'],
  });

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  // Mock data factory
  static List<Product> mockProducts() {
    return [
      Product(
        id: '1',
        name: 'Classic Leather Watch',
        description: 'A timeless leather watch with gold accents. Perfect for any occasion.',
        price: 249.99,
        rating: 4.8,
        reviewCount: 124,
        imageUrl: 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400',
        category: 'Watches',
        isFeatured: true,
      ),
      Product(
        id: '2',
        name: 'Designer Handbag',
        description: 'Elegant handbag crafted from premium leather with gold hardware.',
        price: 189.50,
        rating: 4.9,
        reviewCount: 89,
        imageUrl: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400',
        category: 'Bags',
        isFeatured: true,
      ),
      Product(
        id: '3',
        name: 'Polarized Sunglasses',
        description: 'Stylish sunglasses with UV protection and gold frame details.',
        price: 99.00,
        rating: 4.6,
        reviewCount: 210,
        imageUrl: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400',
        category: 'Accessories',
      ),
      Product(
        id: '4',
        name: 'Gold Pendant Necklace',
        description: 'A stunning gold pendant necklace with a minimalist design.',
        price: 499.00,
        rating: 4.9,
        reviewCount: 56,
        imageUrl: 'https://images.unsplash.com/photo-1599643478518-17488fbbcd75?w=400',
        category: 'Jewelry',
        isFeatured: true,
      ),
      Product(
        id: '5',
        name: 'Minimalist Wallet',
        description: 'Slim leather wallet with RFID blocking technology.',
        price: 79.99,
        rating: 4.4,
        reviewCount: 340,
        imageUrl: 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400',
        category: 'Accessories',
      ),
      Product(
        id: '6',
        name: 'Luxury Perfume',
        description: 'A captivating fragrance with notes of vanilla and sandalwood.',
        price: 129.99,
        rating: 4.7,
        reviewCount: 178,
        imageUrl: 'https://images.unsplash.com/photo-1594035910387-fea47794261f?w=400',
        category: 'Fragrance',
      ),
      Product(
        id: '7',
        name: 'Silk Scarf',
        description: 'Handwoven silk scarf with a vibrant, elegant pattern.',
        price: 45.00,
        rating: 4.5,
        reviewCount: 92,
        imageUrl: 'https://images.unsplash.com/photo-1589656966895-2f33e7653819?w=400',
        category: 'Accessories',
      ),
      Product(
        id: '8',
        name: 'Emerald Ring',
        description: 'A breathtaking emerald ring set in 18k gold.',
        price: 899.00,
        rating: 5.0,
        reviewCount: 23,
        imageUrl: 'https://images.unsplash.com/photo-1605100804763-247f67b2550a?w=400',
        category: 'Jewelry',
        isFeatured: true,
      ),
    ];
  }
}