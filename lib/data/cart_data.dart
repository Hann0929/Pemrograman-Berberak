import 'package:flutter/foundation.dart';

import '../models/part_model.dart';

class CartItem {
  final PartModel part;
  int quantity;

  CartItem({required this.part, this.quantity = 1});
}

final ValueNotifier<List<CartItem>> cartNotifier =
    ValueNotifier<List<CartItem>>([]);

bool addToCart(PartModel part) {
  if (part.stock <= 0) return false;

  final currentList = List<CartItem>.from(cartNotifier.value);
  final existingIndex = currentList.indexWhere(
    (item) => item.part.partNumber == part.partNumber,
  );

  if (existingIndex != -1) {
    if (currentList[existingIndex].quantity < part.stock) {
      currentList[existingIndex].quantity += 1;
    } else {
      return false;
    }
  } else {
    currentList.add(CartItem(part: part, quantity: 1));
  }

  cartNotifier.value = currentList;
  return true;
}

void updateCartQuantity(String partNumber, int delta) {
  final currentList = List<CartItem>.from(cartNotifier.value);
  final index = currentList.indexWhere(
    (item) => item.part.partNumber == partNumber,
  );

  if (index == -1) return;

  final newQty = currentList[index].quantity + delta;
  if (newQty <= 0) {
    currentList.removeAt(index);
  } else if (newQty <= currentList[index].part.stock) {
    currentList[index].quantity = newQty;
  }

  cartNotifier.value = currentList;
}

void removeFromCart(String partNumber) {
  final currentList = List<CartItem>.from(cartNotifier.value);
  currentList.removeWhere((item) => item.part.partNumber == partNumber);
  cartNotifier.value = currentList;
}

void clearCart() {
  cartNotifier.value = [];
}

int parsePriceToInt(String priceStr) {
  final digitsOnly = priceStr.replaceAll(RegExp(r'[^0-9]'), '');
  return int.tryParse(digitsOnly) ?? 0;
}

String formatRupiah(int amount) {
  final str = amount.toString();
  String result = '';
  int count = 0;

  for (int i = str.length - 1; i >= 0; i--) {
    result = str[i] + result;
    count++;
    if (count % 3 == 0 && i != 0) {
      result = '.$result';
    }
  }
  return 'Rp $result';
}

int getTotalCartItems(List<CartItem> items) {
  return items.fold(0, (sum, item) => sum + item.quantity);
}

int getTotalCartPrice(List<CartItem> items) {
  return items.fold(
    0,
    (sum, item) => sum + (parsePriceToInt(item.part.price) * item.quantity),
  );
}
