# CLAUDE.md — SemSaver (FYP, UPSI)

Persistent instructions for any AI assistant working on this project.

## Project
- FYP: *Design and Development of a Personal Financial Budget Management and Tracking Application*
  for **university students in Malaysia** (not only UPSI).
- App name: **SemSaver** (MyBudget → PocketFlow 21/12/2026 → SemSaver 30/12/2026; do not rename again without approval).
  Package/applicationId stay `mybudget_flutter` / `com.example.mybudget_flutter` (do not change).
- Design: dark theme D (DM Sans + Syne in `assets/fonts/`), logo = coin going into a graduation cap on a wallet, on a gold tile (`SemSaverLogo`).
- Stack: Flutter + Dart, Supabase (Auth + PostgreSQL), Provider. Android first. Currency RM.
- App UI language: **English + Bahasa Melayu** (bilingual since 21/12/2026). Explanations to the developer: **Bahasa Melayu**, beginner-friendly.
- UI text goes through the hand-written dictionary in `lib/l10n/` (`context.s.key` in widgets, `S.current.key` elsewhere);
  every key has an English and a Malay text (`_t('English', 'Melayu')`). Learn article content stays in Bahasa Melayu.
  Language is saved on the phone (shared_preferences); first launch follows the phone language.
- Unique focus: semester-based financial planning + smart student allowance management.

## Hard rules
1. Inspect files before editing. Never rebuild from scratch. Keep working features.
2. One phase at a time; explain changes and **wait for approval** before each major phase.
3. Git commit checkpoint before major changes.
4. Never commit secrets. Keys come from `env.json` via `--dart-define-from-file`.
   **Never** put the Supabase service_role key in the app.
5. No destructive SQL (drop/delete/truncate) without approval. New DB changes = new numbered
   file in `supabase/migrations/` (never edit an applied migration).
6. Every user table has RLS owner-only policies. Test isolation.
7. Money: `numeric(12,2)` in DB. Avoid float rounding errors in calculations.
8. Do not install unnecessary dependencies. Check compatibility first.
9. Run `flutter analyze` and `flutter test` after meaningful changes; fix errors before moving on.
10. Never claim a feature works unless verified. Never fabricate test results or user feedback.
11. Update `PROJECT_PROGRESS.md` after each phase.

## Design
Colours in `lib/theme/app_colors.dart`: Dark Green #073F30, Green #126C51, Lime #B8F02B,
Background #F5F8F3, Muted #657F75. Rounded cards, clear summaries, empty/loading/error states,
confirmation dialogs for destructive actions. No unnecessary animation.

## Architecture
```
lib/
  config/        env (Supabase settings from dart-define)
  constants/     categories, universities, options
  content/       financial literacy articles + quizzes (Bahasa Melayu; review facts yearly)
  models/        plain data classes (fromMap / toMap)
  repositories/  Supabase table access (one per module)
  services/      auth and other external services
  providers/     ChangeNotifier state (Provider)
  utils/         validators, calculators, error messages (pure functions -> unit tests)
  widgets/       reusable UI
  screens/       UI only
supabase/migrations/  SQL migrations (run manually in Supabase SQL Editor)
supabase/tests/       local RLS tests (never run on the real project)
```
Screens must not call Supabase directly; go through repositories/services.

## Status
See `PROJECT_PROGRESS.md`.
