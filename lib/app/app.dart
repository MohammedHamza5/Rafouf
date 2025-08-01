import 'package:flutter/material.dart';
import 'package:rafouf/core/routes/route_generator.dart';
import 'package:rafouf/core/routes/route_names.dart';
import 'package:rafouf/core/themes/theme_manager.dart';

class Rafouf extends StatelessWidget {
  const Rafouf({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: RouteGenerator.generateRoute,
      initialRoute: RouteNames.splash,

      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      title: 'Rafouf',
      // home: const Rafouf()
    );
  }
}
