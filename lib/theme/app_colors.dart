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
  static const Color tier1 = Color(0xFFFF5252); // Never Skip
  static const Color tier2 = Color(0xFFFFAB00); // Protect Strongly
  static const Color tier3 = Color(0xFF00C853); // Optimize

  // ── Pillar colours ──
  static const Color pillarBody = Color(0xFFFF6B6B);
  static const Color pillarGut = Color(0xFF4ECDC4);
  static const Color pillarMind = Color(0xFFA18AFF);

  // ── Phase colours ──
  static const Color phase1 = Color(0xFF6C63FF);
  static const Color phase2 = Color(0xFF00BFA5);
  static const Color phase3 = Color(0xFFFF9800);
  static const Color phase4 = Color(0xFFE91E63);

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
}
