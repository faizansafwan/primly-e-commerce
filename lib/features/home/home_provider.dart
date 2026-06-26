import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HomeTab { home, cart, profile }

class HomeState {
  final HomeTab currentTab;
  final int cartItemCount;

  const HomeState({
    this.currentTab = HomeTab.home,
    this.cartItemCount = 0,
  });

  HomeState copyWith({
    HomeTab? currentTab,
    int? cartItemCount,
  }) {
    return HomeState(
      currentTab: currentTab ?? this.currentTab,
      cartItemCount: cartItemCount ?? this.cartItemCount,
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

  void addToCart() {
    state = state.copyWith(cartItemCount: state.cartItemCount + 1);
  }

  void clearCart() {
    state = state.copyWith(cartItemCount: 0);
  }
}

final homeProvider = StateNotifierProvider<HomeProvider, HomeState>((ref) {
  return HomeProvider();
});