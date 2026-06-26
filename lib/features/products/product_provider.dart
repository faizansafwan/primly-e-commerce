import 'package:flutter_riverpod/flutter_riverpod.dart';
import './models/product_model.dart';

class ProductState {
  final List<Product> allProducts;
  final List<Product> filteredProducts;
  final String searchQuery;
  final String selectedCategory;
  final double? minPrice;
  final double? maxPrice;

  const ProductState({
    required this.allProducts,
    required this.filteredProducts,
    this.searchQuery = '',
    this.selectedCategory = 'All',
    this.minPrice,
    this.maxPrice,
  });

  ProductState copyWith({
    List<Product>? allProducts,
    List<Product>? filteredProducts,
    String? searchQuery,
    String? selectedCategory,
    double? minPrice,
    double? maxPrice,
  }) {
    return ProductState(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
    );
  }

  List<String> get categories {
    final cats = allProducts.map((p) => p.category).toSet().toList();
    return ['All', ...cats];
  }
}

class ProductProvider extends StateNotifier<ProductState> {
  ProductProvider() : super(
    ProductState(
      allProducts: Product.mockProducts(),
      filteredProducts: Product.mockProducts(),
    ),
  );

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
    _applyFilters();
  }

  void setCategory(String category) {
    state = state.copyWith(selectedCategory: category);
    _applyFilters();
  }

  void setPriceRange(double? min, double? max) {
    state = state.copyWith(minPrice: min, maxPrice: max);
    _applyFilters();
  }

  void resetFilters() {
    state = state.copyWith(
      searchQuery: '',
      selectedCategory: 'All',
      minPrice: null,
      maxPrice: null,
      filteredProducts: state.allProducts,
    );
  }

  void _applyFilters() {
    var products = state.allProducts;

    // Filter by search query
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      products = products.where((p) =>
        p.name.toLowerCase().contains(query) ||
        p.description.toLowerCase().contains(query)
      ).toList();
    }

    // Filter by category
    if (state.selectedCategory != 'All') {
      products = products.where((p) =>
        p.category == state.selectedCategory
      ).toList();
    }

    // Filter by price range
    if (state.minPrice != null) {
      products = products.where((p) => p.price >= state.minPrice!).toList();
    }
    if (state.maxPrice != null) {
      products = products.where((p) => p.price <= state.maxPrice!).toList();
    }

    state = state.copyWith(filteredProducts: products);
  }
}

final productProvider = StateNotifierProvider<ProductProvider, ProductState>((ref) {
  return ProductProvider();
});