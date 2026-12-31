import 'package:flutter/material.dart';

/// Central colour palette for SemSaver — dark "D" theme (21/12/2026),
/// made darker with the refined design (Phase C1, 25/12/2026).
///
/// Inspired by the Figma Community file "Expensify – Budget Tracker App":
/// deep indigo background, indigo cards, gold accent, and purple / teal /
/// orange for charts and progress rings.
///
/// The older names (green700, gray600, limeBg ...) are kept so every screen
/// still compiles; they now point to the dark palette by MEANING:
///  - green700 / green800 / lime = the accent (gold)
///  - green600 / green500 / green400 = "good" fills (teal)
///  - green50 / green100 / limeBg / gray100 = tinted card fills (dark)
///  - green200 / gray200 / gray300 = borders and tracks (dark)
///  - ink / gray700 / gray600 / gray500 = text, light to muted
/// Text on a gold fill uses [onPrimary]; text on hero cards uses [white]
/// and [heroMuted].
class AppColors {
  AppColors._();

  // ---- Surfaces ----
  static const background = Color(0xFF0C0B1C);
  static const surface = Color(0xFF1A1835); // cards, sheets, dialogs, inputs
  static const surfaceHigh = Color(0xFF28254D); // chips, tiles inside cards, ring tracks
  static const navBar = Color(0xFF121126); // bottom navigation bar
  static const track = Color(0xFF070612); // behind progress bars and segmented buttons
  static const glow = Color(0xFF2C2660); // soft light behind the Home ring
  static const cardGlow = Color(0xFF3B3275); // corner light on highlighted cards

  // ---- Accent (gold) ----
  static const gold = Color(0xFFF4B740);
  static const goldLight = Color(0xFFFFD27A);
  static const onPrimary = Color(0xFF15142A); // text/icons on gold

  // ---- Buttons and fields ----
  static const goldBusy = Color(0xFFC99A3E); // gold button while saving
  static const disabledFill = Color(0xFF28264A);
  static const disabledText = Color(0xFFA8A4C4);
  static const outline = Color(0xFF8A86B8); // secondary button border
  static const fieldBorder = Color(0xFF625E94);
  static const switchOff = Color(0xFF4A4775);

  // ---- Chart / ring colours ----
  static const purple = Color(0xFF8B6CF6);
  static const teal = Color(0xFF1CC6D6);
  static const orange = Color(0xFFF2905F);

  // ---- Brand names kept for compatibility ----
  static const darkGreen = Color(0xFF0E0D20);
  static const green = gold;
  static const lime = gold;
  static const muted = Color(0xFFB9B5CF);

  // ---- "Green" scale, now accent + teal + dark tints ----
  static const green900 = darkGreen; // deepest surface
  static const green800 = goldLight; // emphasis text
  static const green700 = gold; // primary accent
  static const green600 = teal; // positive bars and fills
  static const green500 = Color(0xFF4FD8E4);
  static const green400 = Color(0xFF7FE3EC);
  static const green200 = Color(0xFF3A3762); // borders
  static const green100 = Color(0xFF3A3326); // gold-tinted fill
  static const green50 = Color(0xFF201E40); // subtle fill

  static const limeBg = Color(0xFF332D27); // warm tinted fill

  // ---- Neutrals ----
  static const white = Color(0xFFFFFFFF); // text/icons on dark or coloured fills
  static const ink = Color(0xFFF3F1FA); // main text

  static const gray700 = Color(0xFFD6D2E8);
  static const gray600 = muted;
  static const gray500 = Color(0xFF928EAE);
  static const gray300 = Color(0xFF3A3762);
  static const gray200 = Color(0xFF28254D);
  static const gray100 = Color(0xFF211F42);

  // ---- Text on hero (dark gradient) cards ----
  static const heroMuted = Color(0xFFC9C4E2);

  // ---- Status ----
  static const amber = orange;
  static const amberBg = Color(0xFF3F2A2C);
  static const onAmberBg = Color(0xFFFFD9C4);
  static const tealBg = Color(0xFF143942);
  static const onTealBg = Color(0xFFD3F6FA);
  static const red = Color(0xFFFF7B7B);
  static const redBg = Color(0xFF441F2D);
  static const onRedBg = Color(0xFFFFD6D6);
  static const onRed = Color(0xFF2A0A10); // text on a red fill

  // ---- Translucent white overlays (used on hero cards) ----
  static const white14 = Color(0x24FFFFFF);
  static const white18 = Color(0x2EFFFFFF);
  static const white20 = Color(0x33FFFFFF);

  static const List<Color> primaryGradient = [Color(0xFF28254D), surface];
}
