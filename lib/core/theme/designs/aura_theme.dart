import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:reel/core/theme/app_design.dart';
import 'package:reel/core/theme/app_theme.dart';
import 'package:reel/core/theme/reel_style.dart';

/// One brightness of an Aura-family palette.
class AuraTones {
  final Color surface;
  final Color card;
  final Color high;
  final Color highest;
  final Color ink;
  final Color muted;
  final Color outline;
  final Color outlineVariant;
  final Color accent;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;
  final Color highlight;
  final Color onHighlight;

  /// Switches that are on.
  final Color go;

  const AuraTones({
    required this.surface,
    required this.card,
    required this.high,
    required this.highest,
    required this.ink,
    required this.muted,
    required this.outline,
    required this.outlineVariant,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.highlight,
    required this.onHighlight,
    required this.go,
  });
}

/// The Aura family: calm, glassy and native-feeling, with the same layouts.
/// A recipe sets what makes each one its own: palette, type, shapes and
/// motion.
class AuraRecipe {
  final AppDesign design;
  final Color seed;
  final AuraTones light;
  final AuraTones dark;
  final List<Color> gradient;
  final String displayFamily;
  final String bodyFamily;
  final FontWeight displayWeight;
  final double displayTracking;
  final double controlRadius;
  final double cardRadius;
  final double posterRadius;
  final double clipRadius;

  /// Hairline edges on cards and posters, like light catching glass.
  final bool glassEdge;

  /// Shadows tinted with the accent instead of black.
  final bool glow;
  final NavStyle nav;
  final PageTransitionsBuilder transitions;
  final Duration motion;
  final Curve curve;
  final double pressScale;

  const AuraRecipe({
    required this.design,
    required this.seed,
    required this.light,
    required this.dark,
    required this.gradient,
    this.displayFamily = 'Manrope',
    this.bodyFamily = 'Manrope',
    this.displayWeight = FontWeight.w800,
    this.displayTracking = -0.7,
    this.controlRadius = 16,
    this.cardRadius = 22,
    this.posterRadius = 14,
    this.clipRadius = 24,
    this.glassEdge = false,
    this.glow = false,
    this.nav = NavStyle.glass,
    this.transitions = const CupertinoPageTransitionsBuilder(),
    this.motion = const Duration(milliseconds: 380),
    this.curve = Curves.easeOutQuart,
    this.pressScale = 0.95,
  });

  /// Aura: grouped grey with white cards (true black at night), indigo and
  /// pink, Manrope large titles, squircles and Cupertino springs.
  static const aura = AuraRecipe(
    design: AppDesign.aura,
    seed: Color(0xFF5E5CE6),
    gradient: [Color(0xFF6E6BFF), Color(0xFFB45CFF), Color(0xFFFF6482)],
    light: AuraTones(
      surface: Color(0xFFF2F2F7),
      card: Colors.white,
      high: Color(0xFFE5E5EA),
      highest: Color(0xFFD9D9DF),
      ink: Color(0xFF0B0B0F),
      muted: Color(0xFF6C6C72),
      outline: Color(0xFFAEAEB2),
      outlineVariant: Color(0xFFE0E0E5),
      accent: Color(0xFF5450E0),
      onAccent: Colors.white,
      accentContainer: Color(0xFFE6E5FF),
      onAccentContainer: Color(0xFF1C1A6B),
      highlight: Color(0xFFD1173F),
      onHighlight: Colors.white,
      go: Color(0xFF248A3D),
    ),
    dark: AuraTones(
      surface: Colors.black,
      card: Color(0xFF1C1C1E),
      high: Color(0xFF2C2C2E),
      highest: Color(0xFF3A3A3C),
      ink: Color(0xFFF5F5F7),
      muted: Color(0xFF98989F),
      outline: Color(0xFF636366),
      outlineVariant: Color(0xFF2C2C2E),
      accent: Color(0xFF8E8BFF),
      onAccent: Color(0xFF0B0A33),
      accentContainer: Color(0xFF2B2A5C),
      onAccentContainer: Color(0xFFE2E1FF),
      highlight: Color(0xFFFF6482),
      onHighlight: Color(0xFF2A0010),
      go: Color(0xFF30D158),
    ),
  );

  /// Mist: Aura in daylight tones. Warm sand and paper, sage and terracotta,
  /// Fraunces titles softened over Manrope, rounder corners, slower fades.
  static const mist = AuraRecipe(
    design: AppDesign.mist,
    seed: Color(0xFF3F6F5E),
    gradient: [Color(0xFF3F7F68), Color(0xFF8C7A4E), Color(0xFFC0603F)],
    displayFamily: 'Fraunces',
    displayWeight: FontWeight.w600,
    displayTracking: -0.3,
    controlRadius: 18,
    cardRadius: 26,
    posterRadius: 16,
    clipRadius: 28,
    transitions: FadeForwardsPageTransitionsBuilder(),
    motion: Duration(milliseconds: 460),
    curve: Curves.easeOutCubic,
    pressScale: 0.96,
    light: AuraTones(
      surface: Color(0xFFF6F2EC),
      card: Color(0xFFFFFDF9),
      high: Color(0xFFEDE6DC),
      highest: Color(0xFFE3DACD),
      ink: Color(0xFF1F1B16),
      muted: Color(0xFF675E54),
      outline: Color(0xFFA89E91),
      outlineVariant: Color(0xFFE6DED2),
      accent: Color(0xFF3F6F5E),
      onAccent: Colors.white,
      accentContainer: Color(0xFFDCE9E2),
      onAccentContainer: Color(0xFF15322A),
      highlight: Color(0xFFB5482E),
      onHighlight: Colors.white,
      go: Color(0xFF4E8A6E),
    ),
    dark: AuraTones(
      surface: Color(0xFF151412),
      card: Color(0xFF201E1B),
      high: Color(0xFF2B2825),
      highest: Color(0xFF37332F),
      ink: Color(0xFFF2EEE8),
      muted: Color(0xFFA79F95),
      outline: Color(0xFF6E675F),
      outlineVariant: Color(0xFF2B2825),
      accent: Color(0xFF9CC9B4),
      onAccent: Color(0xFF0F2A20),
      accentContainer: Color(0xFF274036),
      onAccentContainer: Color(0xFFD2EBDF),
      highlight: Color(0xFFF0A08A),
      onHighlight: Color(0xFF3A1206),
      go: Color(0xFF5FA884),
    ),
  );

  /// Nocturne: Aura after dark. Midnight navy, sky-blue accent with a
  /// lavender second, glass cards with hairline edges and an accent glow,
  /// Inter throughout, quick and precise.
  static const nocturne = AuraRecipe(
    design: AppDesign.nocturne,
    seed: Color(0xFF0369A1),
    gradient: [Color(0xFF0284C7), Color(0xFF6366F1), Color(0xFFA855F7)],
    displayFamily: 'Inter',
    bodyFamily: 'Inter',
    displayWeight: FontWeight.w700,
    displayTracking: -0.9,
    controlRadius: 14,
    cardRadius: 20,
    posterRadius: 12,
    clipRadius: 22,
    glassEdge: true,
    glow: true,
    motion: Duration(milliseconds: 320),
    curve: Curves.easeOutCubic,
    pressScale: 0.97,
    light: AuraTones(
      surface: Color(0xFFEEF1FA),
      card: Colors.white,
      high: Color(0xFFE1E6F3),
      highest: Color(0xFFD3DAEC),
      ink: Color(0xFF0B1020),
      muted: Color(0xFF555E7A),
      outline: Color(0xFF9AA3BD),
      outlineVariant: Color(0xFFDCE2F0),
      accent: Color(0xFF0369A1),
      onAccent: Colors.white,
      accentContainer: Color(0xFFD6ECFA),
      onAccentContainer: Color(0xFF062A40),
      highlight: Color(0xFF6D28D9),
      onHighlight: Colors.white,
      go: Color(0xFF0E9F6E),
    ),
    dark: AuraTones(
      surface: Color(0xFF070A14),
      card: Color(0xFF111827),
      high: Color(0xFF1A2236),
      highest: Color(0xFF253049),
      ink: Color(0xFFEEF2FF),
      muted: Color(0xFF9AA4BF),
      outline: Color(0xFF5B6683),
      outlineVariant: Color(0xFF1C2438),
      accent: Color(0xFF7DD3FC),
      onAccent: Color(0xFF04202E),
      accentContainer: Color(0xFF123247),
      onAccentContainer: Color(0xFFCDEBFF),
      highlight: Color(0xFFC4B5FD),
      onHighlight: Color(0xFF1E1240),
      go: Color(0xFF10B981),
    ),
  );

  /// Bloom: Aura warm and expressive. Sunset coral and rose, extra-round
  /// shapes, Bricolage Grotesque titles, a floating tab bar and springs that
  /// overshoot a little.
  static const bloom = AuraRecipe(
    design: AppDesign.bloom,
    seed: Color(0xFFC2410C),
    gradient: [Color(0xFFF05A28), Color(0xFFE6337A), Color(0xFF9333EA)],
    displayFamily: 'BricolageGrotesque',
    displayWeight: FontWeight.w800,
    displayTracking: -0.6,
    controlRadius: 22,
    cardRadius: 30,
    posterRadius: 20,
    clipRadius: 32,
    nav: NavStyle.floating,
    transitions: ZoomPageTransitionsBuilder(),
    motion: Duration(milliseconds: 480),
    curve: Curves.easeOutBack,
    pressScale: 0.93,
    light: AuraTones(
      surface: Color(0xFFFFF5EF),
      card: Colors.white,
      high: Color(0xFFFCE6DA),
      highest: Color(0xFFF7D6C4),
      ink: Color(0xFF2A1410),
      muted: Color(0xFF74554B),
      outline: Color(0xFFB8978B),
      outlineVariant: Color(0xFFF2DCD0),
      accent: Color(0xFFC2410C),
      onAccent: Colors.white,
      accentContainer: Color(0xFFFFE1D2),
      onAccentContainer: Color(0xFF5A1A05),
      highlight: Color(0xFFBE185D),
      onHighlight: Colors.white,
      go: Color(0xFF16A34A),
    ),
    dark: AuraTones(
      surface: Color(0xFF1A0F0C),
      card: Color(0xFF271714),
      high: Color(0xFF33201B),
      highest: Color(0xFF412A23),
      ink: Color(0xFFFFF1EA),
      muted: Color(0xFFC4A79C),
      outline: Color(0xFF7D635A),
      outlineVariant: Color(0xFF3A2620),
      accent: Color(0xFFFF9A6B),
      onAccent: Color(0xFF3A1203),
      accentContainer: Color(0xFF5A2611),
      onAccentContainer: Color(0xFFFFDCCB),
      highlight: Color(0xFFF9A8D4),
      onHighlight: Color(0xFF4A0F2C),
      go: Color(0xFF22C55E),
    ),
  );
}

/// Aura and its variations: grouped backgrounds with cards, frosted glass
/// bars, squircle corners, soft depth and native-feeling motion, dressed by
/// [recipe].
ThemeData auraTheme(Brightness brightness, [AuraRecipe recipe = AuraRecipe.aura]) {
  final dark = brightness == Brightness.dark;
  final t = dark ? recipe.dark : recipe.light;
  final ink = t.ink;
  final indigo = t.accent;
  final pink = t.highlight;
  final card = t.card;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: recipe.seed,
        brightness: brightness,
        dynamicSchemeVariant: DynamicSchemeVariant.neutral,
      ).copyWith(
        primary: indigo,
        onPrimary: t.onAccent,
        primaryContainer: t.accentContainer,
        onPrimaryContainer: t.onAccentContainer,
        secondary: pink,
        onSecondary: t.onHighlight,
        secondaryContainer: t.high,
        onSecondaryContainer: ink,
        tertiary: t.go,
        onTertiary: Colors.white,
        surface: t.surface,
        onSurface: ink,
        onSurfaceVariant: t.muted,
        surfaceContainerLowest: dark ? t.surface : card,
        surfaceContainerLow: card,
        surfaceContainer: card,
        surfaceContainerHigh: t.high,
        surfaceContainerHighest: t.highest,
        outline: t.outline,
        outlineVariant: t.outlineVariant,
        inverseSurface: ink,
        onInverseSurface: t.surface,
      );
  final textTheme = designTextTheme(
    brightness: brightness,
    display: recipe.displayFamily,
    body: recipe.bodyFamily,
    displayWeight: recipe.displayWeight,
    displayTracking: recipe.displayTracking,
    titleWeight: FontWeight.w700,
    bodyWeight: FontWeight.w500,
    labelWeight: FontWeight.w700,
    labelTracking: 0,
  ).apply(bodyColor: ink, displayColor: ink);
  final text = localized(textTheme);
  final squircle = RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(recipe.controlRadius));
  final buttonText = text.labelLarge?.copyWith(fontSize: 15);
  const buttonPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 15);

  return ThemeData(
    colorScheme: scheme,
    brightness: brightness,
    fontFamily: recipe.bodyFamily,
    textTheme: textTheme,
    scaffoldBackgroundColor: scheme.surface,
    canvasColor: scheme.surface,
    dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 0.6, space: 1),
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: ink,
      scrolledUnderElevation: 0,
      centerTitle: false,
      toolbarHeight: 64,
      titleSpacing: 20,
      titleTextStyle: text.headlineMedium?.copyWith(fontSize: 32, letterSpacing: -1.2),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 62,
      indicatorColor: indigo.withValues(alpha: dark ? 0.24 : 0.12),
      indicatorShape: const StadiumBorder(),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(color: states.contains(WidgetState.selected) ? indigo : scheme.onSurfaceVariant),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => text.labelSmall?.copyWith(
          fontSize: 11,
          color: states.contains(WidgetState.selected) ? indigo : scheme.onSurfaceVariant,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(shape: squircle, textStyle: buttonText, padding: buttonPadding),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: squircle,
        textStyle: buttonText,
        padding: buttonPadding,
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(shape: squircle, textStyle: buttonText?.copyWith(fontSize: 15)),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: const StadiumBorder(),
      backgroundColor: indigo,
      foregroundColor: scheme.onPrimary,
      elevation: 6,
      highlightElevation: 2,
      extendedTextStyle: buttonText,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(squircle),
        side: const WidgetStatePropertyAll(BorderSide.none),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? card : scheme.surfaceContainerHigh,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? ink : scheme.onSurfaceVariant,
        ),
        textStyle: WidgetStatePropertyAll(text.labelLarge),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide.none,
      backgroundColor: scheme.surfaceContainerHigh,
      selectedColor: indigo,
      secondarySelectedColor: indigo,
      checkmarkColor: scheme.onPrimary,
      labelStyle: text.labelLarge?.copyWith(fontSize: 13),
      secondaryLabelStyle: text.labelLarge?.copyWith(fontSize: 13, color: scheme.onPrimary),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
    ),
    cardTheme: CardThemeData(
      color: card,
      elevation: 0,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(recipe.cardRadius)),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: indigo,
      titleTextStyle: text.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
    ),
    searchBarTheme: SearchBarThemeData(
      elevation: const WidgetStatePropertyAll(0),
      backgroundColor: WidgetStatePropertyAll(scheme.surfaceContainerHigh),
      shape: WidgetStatePropertyAll(squircle),
      textStyle: WidgetStatePropertyAll(text.bodyLarge),
      constraints: const BoxConstraints(minHeight: 48),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? scheme.tertiary : scheme.surfaceContainerHighest,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: card,
      surfaceTintColor: Colors.transparent,
      dragHandleColor: scheme.outline,
      shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: card,
      shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(28))),
      titleTextStyle: text.titleLarge,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: squircle,
      backgroundColor: scheme.inverseSurface,
      actionTextColor: (dark ? recipe.light : recipe.dark).accent,
    ),
    pageTransitionsTheme: allPlatforms(recipe.transitions),
    extensions: [
      ReelStyle(
        design: recipe.design,
        posterRadius: recipe.posterRadius,
        cardRadius: recipe.cardRadius,
        clipRadius: recipe.clipRadius,
        borderWidth: recipe.glassEdge ? 0.8 : 0,
        borderColor: recipe.glassEdge
            ? (dark ? Colors.white.withValues(alpha: 0.10) : Colors.black.withValues(alpha: 0.07))
            : Colors.transparent,
        hardShadow: Offset.zero,
        hardShadowColor: Colors.transparent,
        softShadow: [
          BoxShadow(
            color: (recipe.glow ? indigo : Colors.black).withValues(
              alpha: recipe.glow ? (dark ? 0.16 : 0.14) : (dark ? 0.5 : 0.10),
            ),
            blurRadius: recipe.glow ? 32 : 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.3 : 0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
        highlight: pink,
        onHighlight: t.onHighlight,
        accentGradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: recipe.gradient),
        capsLabels: false,
        nav: recipe.nav,
        motion: recipe.motion,
        curve: recipe.curve,
        pressScale: recipe.pressScale,
        displayFamily: recipe.displayFamily,
      ),
    ],
  );
}
