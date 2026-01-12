import 'package:flutter/material.dart';

extension ContextNavigation on BuildContext {
  /* ================= PUSH ================= */

  Future<T?> push<T>(String page, {Object? arguments}) {
    return Navigator.pushNamed(this, page, arguments: arguments);
  }

  /* ================= PUSH REPLACEMENT ================= */

  Future<T?> pushReplacement<T>(String page, {Object? arguments}) {
    return Navigator.pushReplacementNamed(this, page, arguments: arguments);
  }

  /* ================= PUSH & CLEAR STACK ================= */

  Future<T?> pushAndRemoveUntil<T>(String page, {Object? arguments}) {
    return Navigator.pushNamedAndRemoveUntil(
      this,
      page,
      (route) => false,
      arguments: arguments,
    );
  }

  /* ================= POP ================= */

  void pop<T>([T? result]) {
    if (Navigator.canPop(this)) {
      Navigator.pop(this, result);
    }
  }

  /* ================= POP TO ROOT ================= */

  void popToRoot() {
    Navigator.popUntil(this, (route) => route.isFirst);
  }

  void showSnackBar(String? message) {
    ScaffoldMessenger.of(
      this,
    ).showSnackBar(SnackBar(content: Text(message ?? 'Terjadi Kesalahan')));
  }

  TextStyle get textRegular =>
      Theme.of(
        this,
      ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400) ??
      const TextStyle();

  TextStyle get textMedium =>
      Theme.of(
        this,
      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500) ??
      const TextStyle();

  TextStyle get textSemiBold =>
      Theme.of(
        this,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600) ??
      const TextStyle();

  TextStyle get textBold =>
      Theme.of(
        this,
      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700) ??
      const TextStyle();
}
