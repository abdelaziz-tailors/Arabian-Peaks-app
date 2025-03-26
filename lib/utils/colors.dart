import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../themes/controllers/theme_controller.dart';

class ColorResources {
  static Color getYellow(BuildContext context) {
    return Provider.of<ThemeController>(context).darkTheme ? const Color(0xFF916129) :  const Color(0xFFFE961C);
  }
}