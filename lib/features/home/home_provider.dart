import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HomeTab { home, cart, profile }

class HomeState {
  final HomeTab currentTab;
  final int cartItemCount;
  
  // Product Details selection state
  final String selectedSize;
  final String selectedColor; 
  final int quantity;

  const HomeState({
    this.currentTab = HomeTab.home,
    this.cartItemCount = 0,
    this.selectedSize = '',
    this.selectedColor = '', 
    this.quantity = 1,
  });

  HomeState copyWith({
    HomeTab? currentTab,
    int? cartItemCount,
    String? selectedSize,
    String? selectedColor,
    int? quantity,
  }) {
    return HomeState(
      currentTab: currentTab ?? this.currentTab,
      cartItemCount: cartItemCount ?? this.cartItemCount,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }
}

class HomeProvider extends StateNotifier<HomeState> {
  HomeProvider() : super(const HomeState());

  void changeTab(HomeTab tab) {
    if (state.currentTab != tab) {
      state = state.copyWith(currentTab: tab);
    }
  }

  void selectSize(String size) {
    state = state.copyWith(selectedSize: size);
  }

  void selectColor(String color) {
    state = state.copyWith(selectedColor: color);
  }

  void incrementQuantity() {
    if (state.quantity < 99) {
      state = state.copyWith(quantity: state.quantity + 1);
    }
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      state = state.copyWith(quantity: state.quantity - 1);
    }
  }

  // Reset selections when leaving details screen
  void resetProductSelection() {
    state = state.copyWith(
      selectedSize: '',
      selectedColor: '',
      quantity: 1,
    );
  }

  void addToCart() {
    state = state.copyWith(cartItemCount: state.cartItemCount + state.quantity);
  }

  void clearCart() {
    state = state.copyWith(cartItemCount: 0);
  }
}

final homeProvider = StateNotifierProvider<HomeProvider, HomeState>((ref) {
  return HomeProvider();
});