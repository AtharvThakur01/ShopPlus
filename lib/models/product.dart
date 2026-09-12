import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.emoji,
    required this.color,
    required this.description,
  });

  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final String emoji;
  final Color color;
  final String description;
}
