import 'package:flutter/material.dart';
import 'package:rafouf/core/themes/color_manager.dart';
import 'package:rafouf/core/themes/style_manager.dart';
import 'package:rafouf/core/themes/values_manager.dart';

enum ButtonType { primary, secondary }

class AppButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final ButtonType type;
  final double height;

  const AppButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.type = ButtonType.primary,
    this.height = AppSize.s50,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    ButtonStyle style;

    switch (type) {
      case ButtonType.primary:
        style = (theme.elevatedButtonTheme.style ?? ElevatedButton.styleFrom())
            .copyWith(
              minimumSize: WidgetStateProperty.all(
                Size(double.infinity, height),
              ),
            );
        break;
      case ButtonType.secondary:
        style = ElevatedButton.styleFrom(
          backgroundColor: ColorManager.darkGreen,
          foregroundColor: ColorManager.white,
          minimumSize: Size(double.infinity, height),
          shape: const StadiumBorder(),
          textStyle: getBoldStyle(fontSize: 16, color: Colors.white),
        );
        break;
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: style,
      child: Text(text),
    );
  }
}
