import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Tokens visuais do DoctorBlues — fonte única de design do projeto.
/// Valores derivados de `docs/doctorblues-ui/src/styles/vars.ts`.
abstract final class AppColors {
  // ── Fundo e camadas ──────────────────────────────────────────────────────
  static const bg = Color(0xFFF4F4F4);
  static const layer01 = Color(0xFFFFFFFF);
  static const layer02 = Color(0xFFF4F4F4);
  static const layerHover = Color(0xFFE8E8E8);

  // ── Bordas ───────────────────────────────────────────────────────────────
  static const borderSubtle = Color(0xFFE0E0E0);
  static const borderStrong = Color(0xFF8D8D8D);

  // ── Texto ────────────────────────────────────────────────────────────────
  static const textPrimary = Color(0xFF161616);
  static const textSecondary = Color(0xFF525252);
  static const textPlaceholder = Color(0xFFA8A8A8);
  static const textOnColor = Color(0xFFFFFFFF);

  // ── Ícones ───────────────────────────────────────────────────────────────
  static const iconPrimary = Color(0xFF161616);
  static const iconSecondary = Color(0xFF525252);

  // ── Marca ────────────────────────────────────────────────────────────────
  static const brand10 = Color(0xFFEDF5FF);
  static const brand20 = Color(0xFFD0E2FF);
  static const brand30 = Color(0xFFA6C8FF);
  static const brand40 = Color(0xFF78A9FF);
  static const brand50 = Color(0xFF4589FF);
  static const brand60 = Color(0xFF0F62FE);
  static const brand70 = Color(0xFF0043CE);
  static const brand80 = Color(0xFF002D9C);

  // ── Semânticas ───────────────────────────────────────────────────────────
  static const success = Color(0xFF198038);
  static const successBg = Color(0xFFDEFBE6);
  static const warning = Color(0xFFF1C21B);
  static const warningBg = Color(0xFFFCF4D6);
  static const danger = Color(0xFFDA1E28);
  static const dangerBg = Color(0xFFFFF1F1);
  static const dangerHover = Color(0xFFBA1B23);
  static const dangerBorder = Color(0xFFF0D4CD);
  static const dangerText = Color(0xFFB15A45);
  static const info = Color(0xFF0F62FE);
  static const infoBg = Color(0xFFEDF5FF);

  // ── Foco e interação ─────────────────────────────────────────────────────
  static const focus = Color(0xFF0F62FE);

  // ── Header escuro (layout.ts) ────────────────────────────────────────────
  static const headerBg = Color(0xFF161616);
  static const headerBorder = Color(0xFF393939);
  static const headerHover = Color(0xFF353535);

  // ── Overlays ─────────────────────────────────────────────────────────────
  static const scrim = Color(0x80161616);

  // ── Sombras ──────────────────────────────────────────────────────────────
  static const shadowLight = Color(0x1A161616);
  static const shadowMedium = Color(0x1F000000);
  static const shadowDark = Color(0x2E000000);

  // ── Bordas semânticas ────────────────────────────────────────────────────
  static const successBorder = Color(0xFFA7D9B6);
  static const dangerBorderSoft = Color(0xFFF4B0B4);

  // ── Presencial (roxo) ────────────────────────────────────────────────────
  static const presencialBg = Color(0xFFF6F2FF);
  static const presencialBorder = Color(0xFFD4BBFF);
  static const presencialIcon = Color(0xFF8A3FFC);

  // ── Semântica suspensa ───────────────────────────────────────────────────
  static const suspensaText = Color(0xFF8E6A00);

  // ── Transparente ─────────────────────────────────────────────────────────
  static const transparent = Color(0x00000000);

  // ── Hero ─────────────────────────────────────────────────────────────────
  static const heroBg = Color(0xFF1535C9);
  static const heroBorder = Color(0x26FFFFFF);
}

/// Escala de espaçamento (`--ab-s-01` … `--ab-s-09`), base 16 px/rem.
abstract final class AppSpacing {
  static const s01 = 2.0;
  static const s02 = 4.0;
  static const s03 = 8.0;
  static const s04 = 12.0;
  static const s05 = 16.0;
  static const s06 = 24.0;
  static const s07 = 32.0;
  static const s08 = 40.0;
  static const s09 = 48.0;
}

/// Dimensões fixas de layout (`--ab-header-h`, `--ab-bottomnav-h`).
abstract final class AppSizes {
  static const headerHeight = 48.0;
  static const bottomNavHeight = 64.0;
  static const markLg = 28.0;
  static const searchRowHeight = 52.0;
  static const filterOptionHeight = 40.0;
  static const filterPanelMaxHeight = 340.0;
  static const proTileListHeight = 220.0;
  static const proTileWidth = 130.0;
  static const avatarMd = 72.0;
  static const specIcon = 40.0;
  static const badgeMin = 16.0;
  static const appBarSpacing = 20.0;

  static double? get iconSize => null;
}

/// Raios de borda — protótipo Carbon usa cantos retos; `full` para avatares.
abstract final class AppRadius {
  static const none = BorderRadius.zero;
  static const xs = BorderRadius.all(Radius.circular(4));
  static const sm = BorderRadius.all(Radius.circular(8));
  static const full = BorderRadius.all(Radius.circular(9999));
}

/// Durações e curvas de animação do protótipo.
abstract final class AppMotion {
  static const fast = Duration(milliseconds: 110);
  static const moderate = Duration(milliseconds: 240);
  static const easing = Cubic(0.2, 0.0, 0.38, 0.9);
}

/// Famílias tipográficas do protótipo (IBM Plex — `lib/assets/fonts/`).
abstract final class AppFonts {
  static const sans = 'IBMPlexSans';
  static const mono = 'IBMPlexMono';
  static const fallback = [sans, 'sans-serif'];
}

/// Sombras reutilizáveis (menus, modais).
abstract final class AppShadows {
  static const dropdown = [
    BoxShadow(color: Color(0x14000000), blurRadius: 6, offset: Offset(0, 2)),
    BoxShadow(color: Color(0x0F000000), blurRadius: 24, offset: Offset(0, 12)),
  ];

  static const modal = [
    BoxShadow(color: Color(0x14000000), blurRadius: 6, offset: Offset(0, 2)),
    BoxShadow(color: Color(0x0F000000), blurRadius: 24, offset: Offset(0, 12)),
  ];
}

/// Monta o [TextTheme] base (14 px, line-height 1.4).
abstract final class AppTypography {
  static TextTheme build({Color primary = AppColors.textPrimary}) {
    const height = 1.4;

    TextStyle style({
      required double size,
      FontWeight weight = FontWeight.w400,
      Color? color,
      double? letterSpacing,
      double? heightOverride,
    }) {
      return TextStyle(
        fontFamily: AppFonts.sans,
        fontFamilyFallback: AppFonts.fallback,
        fontSize: size,
        fontWeight: weight,
        height: heightOverride ?? height,
        letterSpacing: letterSpacing,
        color: color ?? primary,
      );
    }

    return TextTheme(
      displayLarge: style(
        size: 24,
        weight: FontWeight.w400,
        letterSpacing: -0.14,
      ),
      displayMedium: style(
        size: 20,
        weight: FontWeight.w400,
        letterSpacing: -0.1,
      ),
      displaySmall: style(
        size: 16,
        weight: FontWeight.w600,
        letterSpacing: -0.16,
      ),
      headlineLarge: style(size: 24, weight: FontWeight.w400),
      headlineMedium: style(size: 20, weight: FontWeight.w400),
      headlineSmall: style(size: 16, weight: FontWeight.w600),
      titleLarge: style(
        size: 16,
        weight: FontWeight.w600,
        letterSpacing: -0.16,
      ),
      titleMedium: style(size: 14, weight: FontWeight.w500),
      titleSmall: style(size: 14, weight: FontWeight.w500, letterSpacing: 0.48),
      bodyLarge: style(size: 16),
      bodyMedium: style(size: 16),
      bodySmall: style(size: 14, color: AppColors.textSecondary),
      labelLarge: style(size: 16, weight: FontWeight.w500),
      labelMedium: style(
        size: 14,
        weight: FontWeight.w500,
        letterSpacing: 0.48,
      ),
      labelSmall: style(
        size: 12,
        letterSpacing: 0.1,
        color: AppColors.textSecondary,
        heightOverride: 1.2,
      ),
    );
  }
}

/// Tema Material/GetX do aplicativo.
abstract final class AppTheme {
  static const SystemUiOverlayStyle statusBarHero = SystemUiOverlayStyle(
    statusBarColor: AppColors.heroBg,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  );

  static const SystemUiOverlayStyle statusBarClaro = SystemUiOverlayStyle(
    statusBarColor: AppColors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  );

  static ThemeData get light => _build(Brightness.light);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final textTheme = AppTypography.build();

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.brand60,
      onPrimary: AppColors.textOnColor,
      primaryContainer: AppColors.brand10,
      onPrimaryContainer: AppColors.brand70,
      secondary: AppColors.textPrimary,
      onSecondary: AppColors.textOnColor,
      secondaryContainer: AppColors.layer02,
      onSecondaryContainer: AppColors.textPrimary,
      tertiary: AppColors.brand40,
      onTertiary: AppColors.textOnColor,
      error: AppColors.danger,
      onError: AppColors.textOnColor,
      errorContainer: AppColors.dangerBg,
      onErrorContainer: AppColors.danger,
      surface: isLight ? AppColors.layer01 : AppColors.headerBg,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.borderStrong,
      outlineVariant: AppColors.borderSubtle,
      shadow: AppColors.textPrimary,
      scrim: AppColors.scrim,
      inverseSurface: AppColors.headerBg,
      onInverseSurface: AppColors.textOnColor,
      inversePrimary: AppColors.brand40,
      surfaceTint: AppColors.brand60,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.bg,
      canvasColor: AppColors.layer01,
      dividerColor: AppColors.borderSubtle,
      focusColor: AppColors.focus,
      hoverColor: AppColors.layerHover,
      highlightColor: AppColors.brand10,
      splashColor: AppColors.brand10.withValues(alpha: 0.4),
      fontFamily: AppFonts.sans,
      fontFamilyFallback: AppFonts.fallback,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.headerBg,
        foregroundColor: AppColors.textOnColor,
        surfaceTintColor: AppColors.headerBg,
        systemOverlayStyle: statusBarClaro,
        toolbarHeight: AppSizes.headerHeight,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: AppColors.textOnColor,
        ),
        iconTheme: const IconThemeData(color: AppColors.textOnColor, size: 20),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.layer01,
        selectedItemColor: AppColors.textPrimary,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(color: AppColors.iconPrimary, size: 20),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.layer01,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s04,
          vertical: AppSpacing.s03,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.textPlaceholder,
        ),
        labelStyle: textTheme.bodyMedium,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.borderStrong),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.focus, width: 2),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.danger),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.textPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.textOnColor,
        ),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.none),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.layer01,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.none),
        titleTextStyle: textTheme.displayMedium,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.brand60,
        linearTrackColor: AppColors.brand10,
      ),
    );
  }
}
