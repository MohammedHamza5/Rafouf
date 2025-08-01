import 'package:flutter/material.dart';

class NavigationHelper {

  /// الانتقال العادي من صفحة لأخرى
  static Future<T?> navigateTo<T>(
      BuildContext context,
      String routeName, {
        Object? arguments,
      }) async {
    return await Navigator.of(context).pushNamed(
      routeName,
      arguments: arguments,
    );
  }

  /// الانتقال مع استبدال الصفحة الحالية
  static Future<T?> replaceWith<T>(
      BuildContext context,
      String routeName, {
        Object? arguments,
      }) async {
    return await Navigator.of(context).pushReplacementNamed(
      routeName,
      arguments: arguments,
    );
  }

  /// الانتقال وحذف كل الصفحات السابقة 
  static Future<T?> navigateAndClearAll<T>(
      BuildContext context,
      String routeName, {
        Object? arguments,
      }) async {
    return await Navigator.of(context).pushNamedAndRemoveUntil(
      routeName,
          (route) => false, // احذف كل الصفحات السابقة
      arguments: arguments,
    );
  }

  /// الرجوع للصفحة السابقة
  static void goBack(BuildContext context) {
    Navigator.of(context).pop();
  }

  /// الرجوع مع إرسال نتيجة
  static void goBackWithResult(BuildContext context, dynamic result) {
    Navigator.of(context).pop(result);
  }
}
