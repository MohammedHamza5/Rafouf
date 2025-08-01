import 'package:flutter/material.dart';
import 'package:rafouf/core/routes/route_names.dart';
import 'navigation_helper.dart';

class ErrorScreen extends StatelessWidget {
  final String message;
  final String? routeName;

  const ErrorScreen({super.key, required this.message, this.routeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('خطأ'), backgroundColor: Colors.red),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // أيقونة الخطأ
              const Icon(Icons.error_outline, size: 80, color: Colors.red),
              const SizedBox(height: 20),

              // رسالة الخطأ
              Text(
                message,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // اسم الصفحة المفقودة
              if (routeName != null)
                Text(
                  'الصفحة المطلوبة: $routeName',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),

              const SizedBox(height: 30),

              // أزرار التنقل
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // زر الرجوع
                  ElevatedButton(
                    onPressed: () => NavigationHelper.goBack(context),
                    child: const Text('رجوع'),
                  ),
                  // زر الذهاب للرئيسية (يحتاج تعديل اسم الصفحة الرئيسية)
                  ElevatedButton(
                    onPressed: () {
                      NavigationHelper.navigateAndClearAll(
                        context,
                        RouteNames.home,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: const Text('الرئيسية'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
