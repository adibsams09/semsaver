import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthException;

import '../l10n/app_strings.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/error_messages.dart';
import '../utils/validators.dart';
import '../widgets/design_a.dart';
import '../widgets/form_fields.dart';

const String deleteConfirmWord = 'DELETE';

/// True when the student typed the confirmation word exactly (capitals).
bool isDeleteConfirmed(String typed) => typed.trim() == deleteConfirmWord;

/// Wrong current password gets its own message (the login message talks
/// about the email too).
String _authMessage(Object e) {
  if (e is AuthException && e.message.toLowerCase().contains('invalid login credentials')) {
    return S.current.currentPasswordIncorrect;
  }
  return friendlyErrorMessage(e);
}

/// Profile > Privacy & security (Phase 6): what SemSaver stores, change
/// password, delete account.
class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  Widget _point(IconData icon, String title, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RoundIcon(icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: AppText.body, fontWeight: FontWeight.w700, color: AppColors.ink)),
                const SizedBox(height: 2),
                Text(text, style: mutedText),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScreenHeader(context.s.privacySecurity),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
                children: [
                  SectionTitle(context.s.yourData),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(24)),
                    child: Column(
                      children: [
                        _point(Icons.visibility_off_outlined, context.s.whoCanSeeTitle, context.s.whoCanSeeText),
                        _point(Icons.list_alt_outlined, context.s.whatStoredTitle, context.s.whatStoredText),
                        _point(Icons.handshake_outlined, context.s.howUsedTitle, context.s.howUsedText),
                        _point(Icons.lock_outline, context.s.yourPasswordTitle, context.s.yourPasswordText),
                        _point(Icons.phone_android_outlined, context.s.onThisPhoneTitle, context.s.onThisPhoneText),
                        _point(Icons.tune, context.s.yourChoicesTitle, context.s.yourChoicesText),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SectionTitle(context.s.password),
                  const SizedBox(height: 4),
                  Text(context.s.changePasswordSub, style: mutedText),
                  const SizedBox(height: 12),
                  SecondaryButton(
                    label: context.s.changePassword,
                    icon: Icons.lock_outline,
                    onPressed: () => showAppSheet<void>(context, builder: (_) => const _ChangePasswordSheet()),
                  ),
                  const SizedBox(height: 24),
                  SectionTitle(context.s.deleteAccount),
                  const SizedBox(height: 4),
                  Text(context.s.deleteAccountInfo, style: mutedText),
                  const SizedBox(height: 12),
                  DangerButton(
                    label: context.s.deleteMyAccount,
                    icon: Icons.delete_outline,
                    outlined: true,
                    onPressed: () => showDialog<void>(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const _DeleteAccountDialog(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChangePasswordSheet extends StatefulWidget {
  const _ChangePasswordSheet();

  @override
  State<_ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends State<_ChangePasswordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _isSaving = false;
  String? _error;

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isSaving = true;
      _error = null;
    });
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await AuthService().changePassword(currentPassword: _current.text, newPassword: _new.text);
      navigator.pop();
      showAppSnackBarOn(messenger, S.current.passwordChanged);
    } catch (e) {
      if (mounted) setState(() => _error = _authMessage(e));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: AppSheet(
        title: context.s.changePassword,
        children: [
          if (_error != null) ...[
            ErrorBanner(_error!),
            const SizedBox(height: 16),
          ],
          AppTextField(
            label: context.s.currentPassword,
            controller: _current,
            isPassword: true,
            enabled: !_isSaving,
            validator: Validators.loginPassword,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: context.s.newPassword,
            controller: _new,
            isPassword: true,
            helper: context.s.newPasswordHint,
            enabled: !_isSaving,
            validator: Validators.newPassword,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: context.s.confirmNewPassword,
            controller: _confirm,
            isPassword: true,
            enabled: !_isSaving,
            validator: Validators.confirmPassword(() => _new.text),
          ),
          const SizedBox(height: 24),
          PrimaryButton(label: context.s.saveNewPassword, onPressed: _save, isLoading: _isSaving),
        ],
      ),
    );
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog();

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _password = TextEditingController();
  final _word = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    _word.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final navigator = Navigator.of(context);
    try {
      await AuthService().deleteAccount(password: _password.text);
      // Signed out: close everything; the app returns to the Welcome screen.
      navigator.popUntil((route) => route.isFirst);
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = _authMessage(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ready = isDeleteConfirmed(_word.text) && _password.text.isNotEmpty;
    return AppDialog(
      icon: Icons.warning_amber_rounded,
      color: AppColors.red,
      title: context.s.deleteYourAccountQ,
      buttons: [
        DangerButton(label: context.s.deleteMyAccount, onPressed: ready ? _delete : null, isLoading: _busy),
        QuietButton(label: context.s.cancel, onPressed: _busy ? null : () => Navigator.of(context).pop()),
      ],
      children: [
        Text(context.s.deleteAccountWarning, style: mutedText),
        const SizedBox(height: 16),
        AppTextField(
          label: context.s.currentPassword,
          controller: _password,
          isPassword: true,
          enabled: !_busy,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: context.s.typeToConfirm(deleteConfirmWord),
          controller: _word,
          enabled: !_busy,
          hint: deleteConfirmWord,
          textCapitalization: TextCapitalization.characters,
          onChanged: (_) => setState(() {}),
        ),
        if (_error != null) ...[const SizedBox(height: 10), FieldError(_error!)],
      ],
    );
  }
}
