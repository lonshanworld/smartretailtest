import 'package:get/get.dart';
import 'package:myapp/app/data/models/cart_model.dart';
import 'package:myapp/app/data/models/product.dart';
import 'package:myapp/app/data/models/promotion_model.dart';

class CheckoutController extends GetxController {
  final _cart = Cart(items: []).obs;
  Cart get cart => _cart.value;

  void addToCart(Product product) {
    final existingItemIndex = cart.items.indexWhere((item) => item.product.id == product.id);
    if (existingItemIndex != -1) {
      final existingItem = cart.items[existingItemIndex];
      final updatedItem = existingItem.copyWith(quantity: existingItem.quantity + 1);
      cart.items[existingItemIndex] = updatedItem;
    } else {
      cart.items.add(CartItem(product: product, quantity: 1));
    }
    _cart.refresh();
  }

  void removeFromCart(Product product) {
    final existingItemIndex = cart.items.indexWhere((item) => item.product.id == product.id);
    if (existingItemIndex != -1) {
      final existingItem = cart.items[existingItemIndex];
      if (existingItem.quantity > 1) {
        final updatedItem = existingItem.copyWith(quantity: existingItem.quantity - 1);
        cart.items[existingItemIndex] = updatedItem;
      } else {
        cart.items.removeAt(existingItemIndex);
      }
      _cart.refresh();
    }
  }

  void applyPromotion(Promotion promotion) {
    _cart.value = cart.copyWith(promotion: promotion);
  }

  void removePromotion() {
    _cart.value = cart.copyWith(promotion: null);
  }

  double get subtotal {
    return cart.items.fold(0, (total, item) => total + (item.product.price * item.quantity));
  }

  double get discount {
    if (cart.promotion == null) {
      return 0;
    }
    // Implement promotion logic here
    // For now, let's assume a simple percentage discount
    return subtotal * (cart.promotion!.discountPercentage / 100);
  }

  double get total {
    return subtotal - discount;
  }
}
