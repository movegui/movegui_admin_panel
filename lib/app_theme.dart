import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';

class AppTheme {
  static bool isLightTheme = true;

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: AppColors.lightBackground,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      surface: AppColors.card,
      onSurface: AppColors.primary,
      error: AppColors.error,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
    ),

    cardTheme: _cardTheme(AppColors.card),

    inputDecorationTheme: _inputDecorationTheme(),
    elevatedButtonTheme: _elevatedButtonTheme(),
    scrollbarTheme: _scrollbarTheme(),
    textTheme: _textTheme(),
    iconButtonTheme: _iconButtonTheme(),

    iconTheme: const IconThemeData(color: AppColors.primary),

    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: _textTheme().bodyMedium,
      menuStyle: const MenuStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.card),
      ),
    ),

    switchTheme: _switchThemeData(),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: AppColors.darkBackground,

    colorScheme: ColorScheme.light(
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,
      surface: AppColors.darkCard,
      onSurface: AppColors.darkOnSurface,
      error: AppColors.darkError,
    ),

    cardTheme: _cardTheme(AppColors.darkCard),
    inputDecorationTheme: _inputDecorationTheme(),
    elevatedButtonTheme: _elevatedButtonTheme(),
    scrollbarTheme: _scrollbarTheme(),
    textTheme: _textTheme(),
    iconButtonTheme: _iconButtonTheme(),
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: _textTheme().bodyMedium,
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.primary),
      ),
    ),
    switchTheme: _switchThemeData(),
  );

  static CardThemeData _cardTheme(Color color) {
    return CardThemeData(
      color: color,
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  static InputDecorationTheme _inputDecorationTheme() {
    return InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),

      border: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primary),
        borderRadius: BorderRadius.circular(8),
      ),

      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primary),
        borderRadius: BorderRadius.circular(8),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.selectionColor, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),

      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.error),
        borderRadius: BorderRadius.circular(8),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),

      labelStyle: const TextStyle(color: AppColors.primary),
      hintStyle: const TextStyle(color: AppColors.placeHolderText),
      errorStyle: const TextStyle(color: AppColors.error),
      prefixIconColor: AppColors.primary,
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary, // MoveGui
        foregroundColor: AppColors.onPrimary,

        elevation: 3,

        minimumSize: const Size(0, 50),

        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        iconColor: AppColors.onPrimary,
        iconSize: 14,
        disabledForegroundColor: AppColors.placeHolderText,
        disabledIconColor: AppColors.placeHolderText,
      ),
    );
  }

  static IconButtonThemeData _iconButtonTheme() {
    return IconButtonThemeData(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(const EdgeInsets.all(8.0)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        ),
        backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.hovered)) {
            return AppColors.selectionColor;
          }

          if (states.contains(WidgetState.pressed)) {
            return AppColors.selectionColor;
          }

          return Colors.transparent;
        }),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.hovered)) {
            return AppColors.onPrimary;
          }

          return AppColors.primary;
        }),
        iconSize: WidgetStateProperty.all(20),
      ),
    );
  }

  static ScrollbarThemeData _scrollbarTheme() {
    return ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(AppColors.primary),
      trackColor: WidgetStateProperty.all(AppColors.primary),
    );
  }

  static TextTheme _textTheme() {
    return TextTheme(
      // Titres des pages
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),

      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),

      // Titres de cards
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.onPrimary,
      ),

      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
      ),

      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
      ),

      // Texte normal
      bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),

      bodyMedium: TextStyle(fontSize: 16),

      bodySmall: TextStyle(fontSize: 13),

      // Boutons
    );
  }

  static SwitchThemeData _switchThemeData() {
    return SwitchThemeData(
      overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.hovered)) {
          return Colors.transparent;
        }
        return null;
      }),
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.onPrimary; // ON button color
        }

        return Colors.grey; // OFF button color
      }),

      trackColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary; // ON background
        }

        return Colors.grey.shade300; // OFF background
      }),
    );
  }
}
