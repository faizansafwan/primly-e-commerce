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
  
  final List<Map<String, dynamic>> sizes; 
  final List<Map<String, dynamic>> colors; 
  
  
  bool get hasSizes => sizes.isNotEmpty;
  bool get hasColors => colors.isNotEmpty;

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
    this.sizes = const [],
    this.colors = const [],
  });

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  // Mock data factory with variable options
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
        sizes: [
          {'label': 'S (6.5")'},
          {'label': 'M (7.0")'},
          {'label': 'L (7.5")'},
        ],
        colors: [], 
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
        sizes: [
          {'label': 'Small'},
          {'label': 'Medium'},
          {'label': 'Large'},
        ],
        colors: [
          {'label': 'Black', 'hex': '#000000'},
          {'label': 'Tan', 'hex': '#D2B48C'},
          {'label': 'Red', 'hex': '#CC0000'},
        ],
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
        sizes: [],
        colors: [
          {'label': 'Gold', 'hex': '#D2B48C'},
          {'label': 'Black', 'hex': '#000000'},
          {'label': 'Tortoise', 'hex': '#8B5A2B'},
        ],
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
        sizes: [], 
        colors: [], 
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
        
        sizes: [
          {'label': 'Slim'},
          {'label': 'Classic'},
        ],
        colors: [
          {'label': 'Black', 'hex': '#000000'},
          {'label': 'Brown', 'hex': '#8B4513'},
        ],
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
        sizes: [], 
        colors: [], 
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
        sizes: [],
        colors: [
          {'label': 'Red', 'hex': '#CC0000'},
          {'label': 'Blue', 'hex': '#0000CC'},
          {'label': 'Gold', 'hex': '#D2B48C'},
        ],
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
        sizes: [
          {'label': '6'},
          {'label': '7'},
          {'label': '8'},
          {'label': '9'},
        ],
        colors: [], 
      ),
    ];
  }
}