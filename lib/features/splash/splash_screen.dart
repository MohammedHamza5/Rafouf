import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rafouf/core/themes/assets_manager.dart';
import 'package:rafouf/core/routes/navigation_helper.dart';
import 'package:rafouf/core/routes/route_names.dart';
import 'package:rafouf/core/themes/strings_manager.dart';
import 'package:rafouf/core/themes/color_manager.dart';
import 'package:rafouf/core/themes/values_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  _startDelay() {
    _timer = Timer(const Duration(seconds: 3), _goNext);
  }

  _goNext() {
    NavigationHelper.navigateAndClearAll(context, RouteNames.onboarding);
  }

  @override
  void initState() {
    super.initState();
    _startDelay();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ImageAssets.logo,
              width: AppSize.s200,
              height: AppSize.s200h,
            ),
            // SvgPicture.asset(
            //   ImageAssets.splashLogo,
            //   // width: AppSize.s200,
            //   // height: AppSize.s200h,
            // ),
            SizedBox(height: AppSize.s30),
            Text(AppStrings.appName, style: TextTheme.of(context).displayLarge),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
