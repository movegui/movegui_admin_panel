import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/app_theme.dart';
import 'package:movegui_admin_panel/consts/theme_provider.dart';

class Styles {
  static ThemeData themeData(
    ThemeProvider getDarkTheme, {
    required bool isDarkTheme,
    required BuildContext context,
  }) {
    return isDarkTheme ? AppTheme.darkTheme : AppTheme.lightTheme;
  }
}
