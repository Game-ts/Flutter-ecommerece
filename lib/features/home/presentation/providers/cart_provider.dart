import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fake_store_app/features/home/data/models/product_model.dart';
import 'package:fake_store_app/features/home/data/models/cart_item_model.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  static const _cartKey = 'fake_store_cart_data';

  @override
  List<CartItem> build() {
    _loadCart();
    return [];
  }

  // Load cart from SharedPreferences on init
  Future<void> _loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartString = prefs.getString(_cartKey);
      if (cartString != null) {
        final List<dynamic> jsonList = jsonDecode(cartString);
        state = jsonList.map((item) => CartItem.fromJson(item)).toList();
      }
    } catch (e) {
      // In case of error, start with empty cart
      state = [];
    }
  }

  // Save cart to SharedPreferences on every change
  Future<void> _saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = state.map((item) => item.toJson()).toList();
      await prefs.setString(_cartKey, jsonEncode(jsonList));
    } catch (e) {
      // Ignore save errors
    }
  }

  // addToCart(Product product) - adds or increments quantity
  void addToCart(Product product) {
    final existingIndex =
        state.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      final updatedCart = List<CartItem>.from(state);
      final existingItem = updatedCart[existingIndex];
      updatedCart[existingIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
      state = updatedCart;
    } else {
      state = [...state, CartItem(product: product, quantity: 1)];
    }

    _saveCart();
  }

  // removeFromCart(int productId)
  void removeFromCart(int productId) {
    state = state.where((item) => item.product.id != productId).toList();
    _saveCart();
  }

  // updateQuantity(int productId, int quantity)
  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final index = state.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      final updatedCart = List<CartItem>.from(state);
      updatedCart[index] = updatedCart[index].copyWith(quantity: quantity);
      state = updatedCart;
      _saveCart();
    }
  }

  // clearCart()
  void clearCart() {
    state = [];
    _saveCart();
  }
}

class CartMessageNotifier extends Notifier<String?> {
  static const _cartMessageKey = 'fake_store_cart_message';

  @override
  String? build() {
    _loadMessage();
    return null;
  }

  Future<void> _loadMessage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedMessage = prefs.getString(_cartMessageKey);
      state = savedMessage?.isNotEmpty == true ? savedMessage : null;
    } catch (_) {
      state = null;
    }
  }

  Future<void> _saveMessage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (state != null && state!.isNotEmpty) {
        await prefs.setString(_cartMessageKey, state!);
      } else {
        await prefs.remove(_cartMessageKey);
      }
    } catch (_) {
      // Ignore save errors
    }
  }

  void setMessage(String? value) {
    state = value?.trim().isEmpty == true ? null : value;
    _saveMessage();
  }

  void clearMessage() {
    state = null;
    _saveMessage();
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

final cartMessageProvider = NotifierProvider<CartMessageNotifier, String?>(
  CartMessageNotifier.new,
);

// Cart count provider
final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});

// Cart total price provider
final cartTotalPriceProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0.0, (sum, item) => sum + item.totalPrice);
});

// Provider to track if an order was just successfully placed
class OrderPlacedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setPlaced(bool value) {
    state = value;
  }
}

final orderPlacedProvider = NotifierProvider<OrderPlacedNotifier, bool>(
  OrderPlacedNotifier.new,
);

// Provider to track and control the active tab in MainShell
class CurrentTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setTab(int index) {
    state = index;
  }
}

final currentTabProvider = NotifierProvider<CurrentTabNotifier, int>(
  CurrentTabNotifier.new,
);
