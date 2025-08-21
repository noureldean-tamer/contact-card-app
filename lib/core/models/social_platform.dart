import 'package:flutter/material.dart';

/// Abstraction
abstract class SocialPlatform {
  final String name;
  final String url;
  final IconData icon;

  const SocialPlatform({
    required this.name,
    required this.url,
    required this.icon,
  });

  // Polymorphism: طريقة عامة تولّد الـ QR أو تفتح الرابط
  void open();
}
