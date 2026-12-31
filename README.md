# SemSaver

A personal budget management and tracking app for **university students in Malaysia**.
Final Year Project — Universiti Pendidikan Sultan Idris (UPSI).

Built with Flutter (Dart) and Supabase (Authentication + PostgreSQL). Primary platform: Android.

## Quick start

```bash
flutter create --platforms=android .   # first time only: generates android/ (keeps lib/ and pubspec.yaml)
flutter pub get
cp env.example.json env.json   # then fill in your Supabase URL and anon/publishable key
flutter run --dart-define-from-file=env.json
```

Full Supabase setup (database migration, email settings): see `docs/SUPABASE_SETUP.md`.
Building the release APK for UAT testers: see `docs/BUILD_APK.md`.

## Checks

```bash
flutter analyze
flutter test
```

## Project docs
- `PROJECT_PROGRESS.md` — roadmap, completed work, technical decisions
- `CLAUDE.md` — project rules and constraints
- `supabase/migrations/` — database schema with Row Level Security
