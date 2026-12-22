import 'package:material_ui/material_ui.dart';

const Color fallbackSeedColor = Color(0xff1e766a);

ThemeData lightThemeFrom(colorScheme) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    fontFamily: 'Figtree',
    textTheme: ThemeData.light().textTheme.apply(
      fontFamily: 'Figtree-Medium'
    ),
    textButtonTheme: const TextButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    filledButtonTheme: const FilledButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    elevatedButtonTheme: const ElevatedButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    outlinedButtonTheme: const OutlinedButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.1),
          colorScheme.surface
        ) 
      )
    ),
    cardTheme: CardThemeData(
      color: Color.alphaBlend(
        colorScheme.primary.withValues(alpha: 0.1),
        colorScheme.surface
      ),
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colorScheme.surface,
      contentTextStyle: TextStyle(color: colorScheme.onSurface),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

ThemeData darkThemeFrom(colorScheme) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    fontFamily: 'Figtree',
    textTheme: ThemeData.dark().textTheme.apply(
      fontFamily: 'Figtree-Medium'
    ),
    textButtonTheme: const TextButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    filledButtonTheme: const FilledButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    elevatedButtonTheme: const ElevatedButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    outlinedButtonTheme: const OutlinedButtonThemeData(
      variant: StyleVariant.material3Expressive,
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.08),
          colorScheme.surface
        ) 
      )
    ),
    cardTheme: CardThemeData(
      color: Color.alphaBlend(
        colorScheme.primary.withValues(alpha: 0.08),
        colorScheme.surface
      ),
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colorScheme.surface,
      contentTextStyle: TextStyle(color: colorScheme.onSurface),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

ThemeData getDefaultLightTheme() => lightThemeFrom(
  ColorScheme.fromSeed(seedColor: fallbackSeedColor, brightness: Brightness.light),
);

ThemeData getDefaultDarkTheme() => darkThemeFrom(
  ColorScheme.fromSeed(seedColor: fallbackSeedColor, brightness: Brightness.dark),
);
