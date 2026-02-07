import 'perfume.dart';

class CartItem {
  final Perfume perfume;
  int quantity;

  CartItem({required this.perfume, this.quantity = 1});

  double get totalPrice => perfume.price * quantity;
}
