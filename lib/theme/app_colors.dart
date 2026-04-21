import 'package:flutter/material.dart';

class AppColors {
  // ── Primary palette ──
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF3F3D9E);
  static const Color primaryLight = Color(0xFF8B83FF);
  static const Color accent = Color(0xFFFFD700);

  // ── Backgrounds ──
  static const Color bgDark = Color(0xFF0A0E21);
  static const Color bgCard = Color(0xFF1D1F33);
  static const Color bgCardLight = Color(0xFF252840);
  static const Color bgInput = Color(0xFF2A2D45);

  // ── Text ──
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B3C5);
  static const Color textMuted = Color(0xFF6B6F82);

  // ── Status ──
  static const Color success = Color(0xFF00C853);
  static const Color warning = Color(0xFFFFAB00);
  static const Color error = Color(0xFFFF5252);
  static const Color info = Color(0xFF448AFF);

  // ── Tier colours ──
  static const Color tier1 = Color(0xFFFF5252);
  static const Color tier2 = Color(0xFFFFAB00);
  static const Color tier3 = Color(0xFF00C853);

  // ── Pillar colours ──
  static const Color pillarBody = Color(0xFFFF6B6B);
  static const Color pillarGut = Color(0xFF4ECDC4);
  static const Color pillarMind = Color(0xFFA18AFF);

  // ── Phase colours ──
  static const Color phase1 = Color(0xFF6C63FF);
  static const Color phase2 = Color(0xFF00BFA5);
  static const Color phase3 = Color(0xFFFF9800);
  static const Color phase4 = Color(0xFFE91E63);

  // ── Polish additions (additive only) ──
  static const Color cardBorder = Color(0x14FFFFFF);
  static const Color cardHighlight = Color(0x08FFFFFF);
  static const Color primaryGlow = Color(0x336C63FF);

  // ── Gradients ──
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [bgCard, bgCardLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF00E676), Color(0xFF00A344)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color bgDeep = Color(0xFF050814);
  static const Color bgBase = Color(0xFF0A0E1F);
  static const Color bgElevated = Color(0xFF12152B);
  static const Color bgRaised = Color(0xFF1A1E38);
  static const Color bgOverlay = Color(0xFF232749);

  static const Color glassTint = Color(0x14FFFFFF);
  static const Color glassBorder = Color(0x26FFFFFF);
  static const Color glassStroke = Color(0x0DFFFFFF);

  static const Color accentSoft = Color(0xFFA78BFA);
  static const Color accentDeep = Color(0xFF6D28D9);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color accentPink = Color(0xFFEC4899);

  static const Color gold = Color(0xFFF5C243);
  static const Color goldDeep = Color(0xFFB8860B);

  static const Color danger = Color(0xFFEF4444);

  static const Color textFaint = Color(0xFF64748B);

  static const Color border = Color(0xFF1F2542);
  static const Color borderSoft = Color(0x1AFFFFFF);
  static const Color divider = Color(0x0DFFFFFF);

  static const LinearGradient aurora = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8B5CF6), Color(0xFF06B6D4)],
  );

  static const LinearGradient auroraSoft = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFA78BFA), Color(0xFF67E8F9)],
  );

  static const LinearGradient sunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEC4899), Color(0xFFF59E0B)],
  );

  static const LinearGradient elite = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF5C243), Color(0xFFB8860B)],
  );

  static const LinearGradient midnight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF12152B), Color(0xFF050814)],
  );

  static const LinearGradient cardGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x268B5CF6), Color(0x0006B6D4)],
  );

  static const Color tintNutrition = Color(0xFF10B981);
  static const Color tintTraining = Color(0xFFEF4444);
  static const Color tintSleep = Color(0xFF6366F1);
  static const Color tintMindset = Color(0xFFEC4899);
  static const Color tintGut = Color(0xFFF59E0B);
}

class AppShadows {
  AppShadows._();
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x40000000), blurRadius: 24, offset: Offset(0, 8)),
    BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
  ];
  static const List<BoxShadow> cardHover = [
    BoxShadow(color: Color(0x66000000), blurRadius: 32, offset: Offset(0, 12)),
  ];
  static const List<BoxShadow> glowViolet = [
    BoxShadow(color: Color(0x668B5CF6), blurRadius: 32, spreadRadius: -4),
  ];
  static const List<BoxShadow> glowCyan = [
    BoxShadow(color: Color(0x6606B6D4), blurRadius: 32, spreadRadius: -4),
  ];
  static const List<BoxShadow> glowGold = [
    BoxShadow(color: Color(0x66F5C243), blurRadius: 28, spreadRadius: -2),
  ];
  static const List<BoxShadow> innerLift = [
    BoxShadow(color: Color(0x1AFFFFFF), blurRadius: 1, offset: Offset(0, 1)),
  ];
}

class AppBlur {
  AppBlur._();
  static const double subtle = 10;
  static const double medium = 20;
  static const double strong = 30;
}
