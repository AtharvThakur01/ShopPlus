import 'cart_line.dart';

class OrderRecord {
  OrderRecord({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.total,
  });

  final String id;
  final DateTime createdAt;
  final List<CartLine> items;
  final double total;
}
