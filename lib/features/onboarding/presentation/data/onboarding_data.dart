import 'package:flutter/material.dart';

class OnboardingModel {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}

const List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    title: 'Discover Best Restaurants',
    description:
    'Explore top-rated restaurants and delicious meals near you with a modern food ordering experience.',
    icon: Icons.fastfood_sharp,
  ),
  OnboardingModel(
    title: 'Fast Delivery To Your Door',
    description:
    'Get your favorite food delivered quickly and safely with live order tracking and updates.',
    icon: Icons.delivery_dining_rounded,
  ),
  OnboardingModel(
    title: 'Easy Ordering & Payment',
    description:
    'Add items to cart, customize your order, and enjoy a smooth checkout experience.',
    icon: Icons.shopping_cart_checkout_rounded,
  ),
];