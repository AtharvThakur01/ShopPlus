import 'package:flutter/material.dart';

import '../models/product.dart';

const seedProducts = [
  Product(
    id: 1,
    title: 'Urban Runner Sneakers',
    category: 'Footwear',
    price: 89.99,
    rating: 4.7,
    emoji: '👟',
    color: Color(0xFF2563EB),
    description: 'Breathable everyday sneakers with a cushioned sole and city-ready grip.',
  ),
  Product(
    id: 2,
    title: 'Canvas Utility Tote',
    category: 'Accessories',
    price: 42.50,
    rating: 4.5,
    emoji: '👜',
    color: Color(0xFF16A34A),
    description: 'A durable carryall with laptop space, bottle pocket, and reinforced straps.',
  ),
  Product(
    id: 3,
    title: 'Minimal Desk Lamp',
    category: 'Home',
    price: 64.00,
    rating: 4.8,
    emoji: '💡',
    color: Color(0xFFEAB308),
    description: 'Warm dimmable light with a compact metal body for focused desk work.',
  ),
  Product(
    id: 4,
    title: 'Everyday Denim Jacket',
    category: 'Fashion',
    price: 118.00,
    rating: 4.6,
    emoji: '🧥',
    color: Color(0xFF0F766E),
    description: 'A structured layer with soft lining, generous pockets, and timeless styling.',
  ),
  Product(
    id: 5,
    title: 'Smart Fitness Band',
    category: 'Tech',
    price: 129.99,
    rating: 4.4,
    emoji: '⌚',
    color: Color(0xFF7C3AED),
    description: 'Track activity, sleep, heart rate, and notifications from a slim wrist display.',
  ),
  Product(
    id: 6,
    title: 'Ceramic Coffee Set',
    category: 'Kitchen',
    price: 38.75,
    rating: 4.9,
    emoji: '☕',
    color: Color(0xFFEA580C),
    description: 'Two hand-finished mugs with a matching pour-over dripper for slow mornings.',
  ),
];

const productCategories = [
  'All',
  'Footwear',
  'Accessories',
  'Home',
  'Fashion',
  'Tech',
  'Kitchen',
];
