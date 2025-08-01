import 'package:flutter/material.dart';
import 'package:rafouf/core/routes/route_names.dart';
import 'package:rafouf/core/themes/strings_manager.dart';
import 'package:rafouf/features/auth/presentation/screens/login_screen.dart';
import 'package:rafouf/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:rafouf/features/splash/splash_screen.dart';
import 'error_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // ====== الصفحات الأساسية ======
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case RouteNames.onboarding:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());

      case RouteNames.home:
      // return MaterialPageRoute(builder: (_) => const HomeScreen());

      // ====== صفحات تسجيل الدخول ======
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case RouteNames.signup:
      // return MaterialPageRoute(builder: (_) => const signupScreen());

      case RouteNames.changePassword:
      // return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());

      case RouteNames.editProfile:
      // return MaterialPageRoute(builder: (_) => const EditProfileScreen());

      // case RouteNames.forgotPassword:
      //   return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      // ====== صفحات المستخدم ======
      case RouteNames.profile:
      // return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case RouteNames.settings:
      // return MaterialPageRoute(builder: (_) => const SettingsScreen());

      case RouteNames.notifications:
      // return MaterialPageRoute(builder: (_) => const NotificationsScreen());

      case RouteNames.notificationsList:
      // return MaterialPageRoute(builder: (_) =>  NotificationsListScreen());

      // case RouteNames.playerDetails:
      // // مثال على صفحة تحتاج بيانات
      //   final playerId = settings.arguments as String?;
      //   if (playerId == null) {
      //     return _errorRoute('معرف اللاعب مطلوب');
      //   }
      //   return MaterialPageRoute(
      //     builder: (_) => PlayerDetailsScreen(playerId: playerId),
      //   );

      // ====== الصفحة الافتراضية للأخطاء ======
      default:
        return _errorRoute(AppStrings.notFound);
    }
  }

  /// إنشاء صفحة خطأ
  static MaterialPageRoute _errorRoute(String message) {
    return MaterialPageRoute(builder: (_) => ErrorScreen(message: message));
  }
}














/*
 
 Please create a complete Web application called "Flutter Theme Generator".

### Features:

1. User Interface:
- A clean, responsive form UI that allows users to input the following design parameters:
  - Primary Color (Color Picker or Hex input)
  - Secondary Color (Color Picker or Hex input)
  - Background Color (Color Picker or Hex input)
  - Text Color (Color Picker or Hex input)
  - Gray Color (Color Picker or Hex input)
  - Font Family (Text input, e.g., "BeVietnamPro")
  - Font Sizes constants: s12, s14, s16, s18, s20, s24, s28, s32 (numeric inputs)
  - Font Weights: Regular (w400), Medium (w500), SemiBold (w600), Bold (w700)
  - Margins constants: m8, m12, m16, m20 (numeric inputs)
  - Paddings constants: p8, p12, p16, p20 (numeric inputs)
  - Sizes constants: s0, s1.5, s2, s4, s8, s12 (numeric inputs)

2. Generate Theme Files:
- Upon clicking a "Generate Theme" button, the app dynamically generates the following Dart files with proper Flutter code, each reflecting the user inputs:

lib/
└── core/
└── themes/
├── color_manager.dart
├── font_manager.dart
├── style_manager.dart
├── values_manager.dart
├── text_theme_manager.dart
├── input_decoration_theme.dart
└── theme_manager.dart


- Each file must:
- Follow Dart and Flutter best practices.
- Contain well-formatted, commented, and readable code.
- Define constants, classes, or functions that represent the colors, fonts, styles, sizes, text themes, input decoration themes, and the main ThemeData.

3. Preview & Download:
- The app should display a code preview of each generated Dart file in separate tabs or sections.
- Provide a "Download All" button that packages all generated files into a ZIP archive for download.

4. Additional Requirements:
- Use Flutter Material Design for the UI.
- Use a state management solution (like StatefulWidget or Provider).
- Use a color picker widget for color inputs.
- Include validation for inputs (e.g., valid hex colors, non-empty font family).
- The UI should be user-friendly, intuitive, and responsive.
- Provide error handling and user feedback for invalid inputs.

---

### Deliverables:
- Full Flutter Web app source code.
- The Dart code generation logic for the theme files.
- UI code for the input form, preview tabs, and ZIP download.
- Comments explaining key parts of the code.

---

Make sure the app is self-contained and can be run with Flutter Web commands without extra configuration.


*/ 
