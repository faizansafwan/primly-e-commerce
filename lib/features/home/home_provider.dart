import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../products/models/product_model.dart';

// 1. Define a CartItem model
class CartItem {
  final Product product;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      selectedSize: selectedSize,
      selectedColor: selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }
}

enum HomeTab { home, cart, profile, orders }
class OrderItem {
  final String id;
  final String date;
  final List<CartItem> items; 
  final String status; 

  OrderItem({
    required this.id,
    required this.date,
    required this.items,
    required this.status,
  });

  // Calculate total for the entire order
  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice);
}

class HomeState {
  final HomeTab currentTab;
  final List<CartItem> cartItems;
  final List<OrderItem> orders; 
  
  // Product Details selection state
  final String selectedSize;
  final String selectedColor; 
  final int quantity;

  const HomeState({
    this.currentTab = HomeTab.home,
    this.cartItems = const [],
    this.orders = const [], 
    this.selectedSize = '',
    this.selectedColor = '', 
    this.quantity = 1,
  });

  double get cartTotal => cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  int get cartItemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  HomeState copyWith({
    HomeTab? currentTab,
    List<CartItem>? cartItems,
    List<OrderItem>? orders, 
    String? selectedSize,
    String? selectedColor,
    int? quantity,
  }) {
    return HomeState(
      currentTab: currentTab ?? this.currentTab,
      cartItems: cartItems ?? this.cartItems,
      orders: orders ?? this.orders,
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

  void resetProductSelection() {
    state = state.copyWith(
      selectedSize: '',
      selectedColor: '',
      quantity: 1,
    );
  }

  // Add to cart with specific size/color/quantity
  void addToCart(Product product, String size, String color, int qty) {
    final existingItemIndex = state.cartItems.indexWhere(
      (item) => item.product.id == product.id && item.selectedSize == size && item.selectedColor == color
    );

    List<CartItem> updatedCart = List.from(state.cartItems);

    if (existingItemIndex != -1) {
      
      final existingItem = updatedCart[existingItemIndex];
      updatedCart[existingItemIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + qty,
      );
    } else {
      // add to list
      updatedCart.add(CartItem(
        product: product,
        selectedSize: size,
        selectedColor: color,
        quantity: qty,
      ));
    }

    state = state.copyWith(cartItems: updatedCart);
  }

  void removeFromCart(CartItem item) {
    final updatedCart = List<CartItem>.from(state.cartItems)..remove(item);
    state = state.copyWith(cartItems: updatedCart);
  }

  
  void updateCartItemQuantity(CartItem item, int newQuantity) {
    final index = state.cartItems.indexOf(item);
    if (index != -1) {
      final updatedCart = List<CartItem>.from(state.cartItems);
      updatedCart[index] = item.copyWith(quantity: newQuantity);
      state = state.copyWith(cartItems: updatedCart);
    }
  }

  // Clear entire cart
  void clearCart() {
    state = state.copyWith(cartItems: []);
  }

  void initializeProductSelections(Product product) {
    String defaultSize = '';
    String defaultColor = '';

    if (product.hasSizes && product.sizes.isNotEmpty) {
      defaultSize = product.sizes.first['label'];
    }
    if (product.hasColors && product.colors.isNotEmpty) {
      defaultColor = product.colors.first['label'];
    }

    state = state.copyWith(
      selectedSize: defaultSize,
      selectedColor: defaultColor,
      quantity: 1,
    );
  }

    void placeOrder() {
    if (state.cartItems.isEmpty) return;

    // Create ONE OrderItem containing all items currently in the cart
    final newOrder = OrderItem(
      id: '#ORD-${DateTime.now().year}-${(DateTime.now().millisecondsSinceEpoch % 10000).toString().padLeft(4, '0')}',
      date: '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
      items: List.from(state.cartItems), // Copy all cart items into this order
      status: 'Processing',
    );

    // Add the new order to the top of the list
    final updatedOrders = [newOrder, ...state.orders];

    state = state.copyWith(
      orders: updatedOrders,
      cartItems: [], // Clear the cart
    );
  }

    void loadMockOrders() {
    final mockProduct1 = Product.mockProducts()[0];
    final mockProduct2 = Product.mockProducts()[1];
    final mockProduct3 = Product.mockProducts()[3];

    state = state.copyWith(
      orders: [
        OrderItem(
          id: '#ORD-2026-001',
          date: '26/6/2026',
          items: [
            //  Pass ALL required arguments to CartItem
            CartItem(
              product: mockProduct1, 
              selectedSize: 'M', 
              selectedColor: 'Gold', 
              quantity: 2
            ),
            CartItem(
              product: mockProduct3, 
              selectedSize: '', 
              selectedColor: '', 
              quantity: 1
            ),
          ],
          status: 'Delivered',
        ),
        OrderItem(
          id: '#ORD-2026-002',
          date: '20/6/2026',
          items: [
            // Pass ALL required arguments to CartItem
            CartItem(
              product: mockProduct2, 
              selectedSize: 'Small', 
              selectedColor: 'Black', 
              quantity: 1
            ),
          ],
          status: 'Shipped',
        ),
      ],
    );
  }
}

final homeProvider = StateNotifierProvider<HomeProvider, HomeState>((ref) {
  return HomeProvider();
});