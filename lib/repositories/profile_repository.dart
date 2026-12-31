import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/notification_settings.dart';
import '../models/student_profile.dart';
import '../utils/money.dart';

/// Reads and updates the signed-in student's row in `profiles`.
/// Row Level Security on the server makes sure a student can only
/// ever reach their own row.
class ProfileRepository {
  ProfileRepository({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  static const _table = 'profiles';

  Future<StudentProfile?> fetchCurrentProfile() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final row = await _client.from(_table).select().eq('id', user.id).maybeSingle();
    return row == null ? null : StudentProfile.fromMap(row);
  }

  /// Notification preferences of the signed-in student (defaults if the
  /// columns from migration 0003 are not there yet).
  Future<NotificationSettings> fetchNotificationSettings() async {
    final user = _client.auth.currentUser;
    if (user == null) return const NotificationSettings(enabled: false);
    try {
      final row = await _client
          .from(_table)
          .select('notifications_enabled, daily_reminder_enabled, daily_reminder_time')
          .eq('id', user.id)
          .maybeSingle();
      return row == null ? const NotificationSettings() : NotificationSettings.fromMap(row);
    } on PostgrestException {
      return const NotificationSettings(enabled: false);
    }
  }

  /// Month (first day) when budgets were last copied automatically.
  Future<DateTime?> fetchBudgetCopyMonth() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    try {
      final row = await _client
          .from(_table)
          .select('last_budget_copy_month')
          .eq('id', user.id)
          .maybeSingle();
      final value = row?['last_budget_copy_month'] as String?;
      return value == null ? null : DateTime.parse(value);
    } on PostgrestException {
      return null; // migration 0004 not run yet
    }
  }

  /// Automatic monthly budgets on/off (migration 0006). Defaults to on.
  Future<bool> fetchAutoBudget() async {
    final user = _client.auth.currentUser;
    if (user == null) return false;
    try {
      final row = await _client.from(_table).select('auto_budget').eq('id', user.id).maybeSingle();
      return (row?['auto_budget'] as bool?) ?? true;
    } on PostgrestException {
      return false; // migration 0006 not run yet
    }
  }

  /// Auto budget switch and monthly savings target (migrations 0006/0007).
  /// A null target means "follow SemSaver's suggestion".
  Future<({bool autoBudget, int? savingsTargetCents})> fetchBudgetSettings() async {
    final user = _client.auth.currentUser;
    if (user == null) return (autoBudget: false, savingsTargetCents: null);
    try {
      final row = await _client
          .from(_table)
          .select('auto_budget, monthly_savings_target')
          .eq('id', user.id)
          .maybeSingle();
      final target = row?['monthly_savings_target'];
      return (
        autoBudget: (row?['auto_budget'] as bool?) ?? true,
        savingsTargetCents: target == null ? null : Money.toCents(target),
      );
    } on PostgrestException {
      // Migration 0007 not run yet: fall back to the auto switch only.
      return (autoBudget: await fetchAutoBudget(), savingsTargetCents: null);
    }
  }

  /// Saves the monthly savings target; null = follow the suggestion.
  Future<void> setSavingsTarget(int? cents) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    await _client
        .from(_table)
        .update({'monthly_savings_target': cents == null ? null : Money.toDb(cents)}).eq('id', user.id);
  }

  /// Saves the chosen cat avatar (null = initials). Migration 0010.
  Future<void> setAvatar(String? key) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    await _client.from(_table).update({'avatar_key': key}).eq('id', user.id);
  }

  Future<void> setAutoBudget(bool enabled) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    await _client.from(_table).update({'auto_budget': enabled}).eq('id', user.id);
  }

  Future<void> setBudgetCopyMonth(DateTime month) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    final m = '${month.year}-${month.month.toString().padLeft(2, '0')}-01';
    await _client.from(_table).update({'last_budget_copy_month': m}).eq('id', user.id);
  }

  Future<void> updateNotificationSettings(NotificationSettings settings) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    await _client.from(_table).update(settings.toMap()).eq('id', user.id);
  }

  Future<StudentProfile> updateProfile(StudentProfile profile) async {
    final row = await _client
        .from(_table)
        .update(profile.toUpdateMap())
        .eq('id', profile.id)
        .select()
        .single();
    return StudentProfile.fromMap(row);
  }

  /// Deletes ALL of the signed-in student's records but keeps the account
  /// and profile (migration 0005). Runs as one database transaction, under
  /// the student's own Row Level Security.
  Future<void> resetMyData() async {
    await _client.rpc('reset_my_data');
  }
}
