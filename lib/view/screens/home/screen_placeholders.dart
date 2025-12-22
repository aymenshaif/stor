import 'package:flutter/material.dart';

// شاشة رئيسية مؤقتة (سنحذفها عندما نصمم الحقيقية)
class HomeScreenPlaceholder extends StatelessWidget {
  const HomeScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Home Screen Content Here"));
  }
}

class FavoritesScreenPlaceholder extends StatelessWidget {
  const FavoritesScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Favorites Screen"));
  }
}

class CartScreenPlaceholder extends StatelessWidget {
  const CartScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Cart Screen"));
  }
}

class SettingsScreenPlaceholder extends StatelessWidget {
  const SettingsScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Settings Screen"));
  }
}