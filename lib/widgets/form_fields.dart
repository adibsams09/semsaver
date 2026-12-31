import 'package:flutter/material.dart';

import '../constants/student_options.dart';
import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils.dart';
import '../utils/validators.dart';
import 'design_a.dart';
import 'form_layout.dart';

export 'form_layout.dart';

/// Shared input styling so every form in the app looks the same.
InputDecoration appInputDecoration({String? hint, IconData? icon, Widget? suffix, String? helper}) {
  OutlineInputBorder border(Color color, [double width = 1.5]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.gray500, fontSize: AppText.body),
    prefixIcon: icon == null ? null : Icon(icon, size: 20, color: AppColors.gray600),
    suffixIcon: suffix,
    filled: true,
    fillColor: AppColors.surface,
    isDense: true,
    counterText: '',
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
    helperText: helper,
    helperMaxLines: 3,
    helperStyle: mutedText,
    border: border(AppColors.fieldBorder),
    enabledBorder: border(AppColors.fieldBorder),
    disabledBorder: border(AppColors.gray200),
    focusedBorder: border(AppColors.gold, 2),
    errorBorder: border(AppColors.red),
    focusedErrorBorder: border(AppColors.red, 2),
    errorStyle: const TextStyle(fontSize: AppText.small, color: AppColors.red),
    errorMaxLines: 2,
  );
}

class FieldLabel extends StatelessWidget {
  final String text;
  const FieldLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontSize: AppText.small, fontWeight: FontWeight.w500, color: AppColors.gray600),
      ),
    );
  }
}

class FormSectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const FormSectionTitle(this.title, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: AppText.section, fontWeight: FontWeight.w700, color: AppColors.ink)),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle!, style: mutedText),
          ],
        ],
      ),
    );
  }
}

/// Text field with a label above it. Set [isPassword] to get a
/// show/hide toggle.
class AppTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;

  /// Short rule that stays visible under the field.
  final String? helper;
  final IconData? icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool isPassword;
  final bool enabled;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final int? maxLength;
  final ValueChanged<String>? onFieldSubmitted;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.helper,
    this.icon,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.isPassword = false,
    this.enabled = true,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.onFieldSubmitted,
    this.onChanged,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    Widget? suffix;
    if (widget.isPassword) {
      suffix = IconButton(
        tooltip: _obscured ? context.s.showPassword : context.s.hidePassword,
        icon: Icon(
          _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 20,
          color: AppColors.gray600,
        ),
        onPressed: () => setState(() => _obscured = !_obscured),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(widget.label),
        TextFormField(
          controller: widget.controller,
          enabled: widget.enabled,
          obscureText: widget.isPassword && _obscured,
          autocorrect: !widget.isPassword,
          enableSuggestions: !widget.isPassword,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          textCapitalization: widget.textCapitalization,
          maxLength: widget.maxLength,
          validator: widget.validator,
          onFieldSubmitted: widget.onFieldSubmitted,
          onChanged: widget.onChanged,
          errorBuilder: _fieldError,
          style: TextStyle(
            fontSize: AppText.body,
            color: widget.enabled ? AppColors.ink : AppColors.gray600,
          ),
          decoration: appInputDecoration(hint: widget.hint, icon: widget.icon, suffix: suffix, helper: widget.helper),
        ),
      ],
    );
  }
}

/// Dropdown with a label above it.
class AppDropdownField<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final String? hint;

  const AppDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.validator,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        DropdownButtonFormField<T>(
          initialValue: value,
          items: items,
          onChanged: onChanged,
          validator: validator,
          isExpanded: true,
          errorBuilder: _fieldError,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.gray600),
          dropdownColor: AppColors.surfaceHigh,
          borderRadius: BorderRadius.circular(16),
          style: const TextStyle(fontFamily: AppFonts.body, fontSize: AppText.body, color: AppColors.ink),
          decoration: appInputDecoration(hint: hint),
        ),
      ],
    );
  }
}

/// University field: suggests Malaysian universities as the student
/// types, but any university name can be entered.
class UniversityField extends StatefulWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const UniversityField({super.key, required this.controller, this.validator});

  @override
  State<UniversityField> createState() => _UniversityFieldState();
}

class _UniversityFieldState extends State<UniversityField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Iterable<String> _suggestions(TextEditingValue value) {
    final query = value.text.trim().toLowerCase();
    if (query.isEmpty) return malaysianUniversities;
    return malaysianUniversities.where((u) => u.toLowerCase().contains(query));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(context.s.university),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            return RawAutocomplete<String>(
              textEditingController: widget.controller,
              focusNode: _focusNode,
              optionsBuilder: _suggestions,
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextFormField(
                  controller: controller,
                  focusNode: focusNode,
                  validator: widget.validator,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  maxLength: 150,
                  errorBuilder: _fieldError,
                  style: const TextStyle(fontSize: AppText.body, color: AppColors.ink),
                  decoration: appInputDecoration(
                    hint: context.s.universityHint,
                    icon: Icons.search,
                    helper: context.s.universityNotListed,
                  ),
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    elevation: 4,
                    color: AppColors.surfaceHigh,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: 240, maxWidth: width),
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        shrinkWrap: true,
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final option = options.elementAt(index);
                          return ListTile(
                            title: Text(option,
                                style: const TextStyle(fontSize: AppText.body, color: AppColors.ink, height: 1.3)),
                            onTap: () => onSelected(option),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

/// The gold button: one per screen, for the main action.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const PrimaryButton({super.key, required this.label, required this.onPressed, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.onPrimary,
          // While saving it stays gold (busy); when not allowed it is grey.
          disabledBackgroundColor: isLoading ? AppColors.goldBusy : AppColors.disabledFill,
          disabledForegroundColor: isLoading ? AppColors.onPrimary : AppColors.disabledText,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          shape: appButtonShape,
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2.4, color: AppColors.onPrimary),
              )
            : ButtonLabel(label),
      ),
    );
  }
}

/// Outlined button for the second choice.
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const SecondaryButton({super.key, required this.label, required this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          disabledForegroundColor: AppColors.disabledText,
          side: BorderSide(color: onPressed == null ? AppColors.gray300 : AppColors.outline, width: 1.5),
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          shape: appButtonShape,
        ),
        child: ButtonLabel(label, icon: icon),
      ),
    );
  }
}

/// Red box used to show an error above a form.
class ErrorBanner extends StatelessWidget {
  final String message;
  const ErrorBanner(this.message, {super.key});

  @override
  Widget build(BuildContext context) => Semantics(liveRegion: true, child: NoteBox(message, kind: NoteKind.error));
}

void showAppSnackBar(
  BuildContext context,
  String message, {
  bool isError = false,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  showAppSnackBarOn(ScaffoldMessenger.of(context), message,
      isError: isError, actionLabel: actionLabel, onAction: onAction);
}

/// Same as [showAppSnackBar] but with a messenger captured earlier (useful
/// after closing a sheet or screen).
void showAppSnackBarOn(
  ScaffoldMessengerState messenger,
  String message, {
  bool isError = false,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: isError ? AppColors.onRed : AppColors.ink)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? AppColors.red : AppColors.surfaceHigh,
        // Since Flutter 3.38 a snack bar with an action (such as "Undo")
        // stays until tapped. SemSaver messages always close by themselves;
        // ones with an action stay a little longer so there is time to tap.
        persist: false,
        duration: Duration(seconds: actionLabel == null ? 4 : 6),
        action: actionLabel == null || onAction == null
            ? null
            : SnackBarAction(label: actionLabel, textColor: isError ? AppColors.onRed : AppColors.gold, onPressed: onAction),
      ),
    );
}

/// Asks the user to confirm an action. Returns true if they confirm.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool isDestructive = false,

  /// Defaults to a bin for deleting, otherwise a question mark.
  IconData? icon,
  String? cancelLabel,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      void close(bool value) => Navigator.of(dialogContext).pop(value);
      return AppDialog(
        icon: icon ?? (isDestructive ? Icons.delete_outline : Icons.help_outline),
        color: isDestructive ? AppColors.red : AppColors.gold,
        title: title,
        buttons: [
          if (isDestructive)
            DangerButton(label: confirmLabel, onPressed: () => close(true))
          else
            PrimaryButton(label: confirmLabel, onPressed: () => close(true)),
          QuietButton(label: cancelLabel ?? context.s.cancel, onPressed: () => close(false)),
        ],
        children: [
          Text(keepAmounts(message), style: const TextStyle(fontSize: AppText.body, color: AppColors.gray700, height: 1.45)),
        ],
      );
    },
  );
  return result ?? false;
}

/// Amount field in RM. Set [required] to false for optional amounts.
class MoneyField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool required;

  /// Required, but RM 0 is accepted.
  final bool allowZero;
  final bool enabled;
  final bool autofocus;
  final String? hint;
  final ValueChanged<String>? onChanged;

  const MoneyField({
    super.key,
    required this.label,
    required this.controller,
    this.required = true,
    this.allowZero = false,
    this.enabled = true,
    this.autofocus = false,
    this.hint,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        TextFormField(
          controller: controller,
          enabled: enabled,
          autofocus: autofocus,
          errorBuilder: _fieldError,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          maxLength: 13,
          onChanged: onChanged,
          validator: (v) => Validators.amount(v, required: required, allowZero: allowZero),
          style: const TextStyle(
              fontSize: AppText.body, color: AppColors.ink, fontWeight: FontWeight.w500, fontFeatures: AppText.tabular),
          decoration: appInputDecoration(
            hint: hint ?? (required ? '0.00' : context.s.optionalAmountHint),
          ).copyWith(
            // As an icon, "RM" is visible even while the field is empty.
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 16, right: 8),
              child: Text('RM', style: TextStyle(fontSize: AppText.body, color: AppColors.gray600)),
            ),
            prefixIconConstraints: const BoxConstraints(),
          ),
        ),
      ],
    );
  }
}

/// Tappable date field that opens the date picker.
class AppDateField extends StatelessWidget {
  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final DateTime firstDate;
  final DateTime lastDate;
  final bool enabled;
  /// Text when no date is chosen (null = "Select date").
  final String? placeholder;
  final String? errorText;

  const AppDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.firstDate,
    required this.lastDate,
    this.enabled = true,
    this.placeholder,
    this.errorText,
  });

  Future<void> _pick(BuildContext context) async {
    var initial = value ?? DateTime.now();
    if (initial.isBefore(firstDate)) initial = firstDate;
    if (initial.isAfter(lastDate)) initial = lastDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked != null) onChanged(AppDates.dateOnly(picked));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        PickBox(
          text: value == null ? (placeholder ?? context.s.selectDate) : AppDates.format(value!),
          isEmpty: value == null,
          icon: Icons.calendar_today_outlined,
          hasError: errorText != null,
          onTap: enabled ? () => _pick(context) : null,
        ),
        if (errorText != null)
          Padding(padding: const EdgeInsets.only(top: 6), child: FieldError(errorText!)),
      ],
    );
  }
}

/// Looks like a text field but opens a picker when tapped.
class PickBox extends StatelessWidget {
  final String text;
  final bool isEmpty;
  final IconData icon;
  final bool hasError;
  final VoidCallback? onTap;
  const PickBox({
    super.key,
    required this.text,
    this.isEmpty = false,
    required this.icon,
    this.hasError = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final muted = isEmpty || onTap == null;
    return Semantics(
      button: true,
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
              color: hasError ? AppColors.red : (onTap == null ? AppColors.gray200 : AppColors.fieldBorder),
              width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 54),
            padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(text,
                      style: TextStyle(fontSize: AppText.body, color: muted ? AppColors.gray600 : AppColors.ink)),
                ),
                const SizedBox(width: 6),
                Icon(icon, size: 18, color: AppColors.gray600),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Box with a tip or explanation.
class InfoBox extends StatelessWidget {
  final String text;
  const InfoBox(this.text, {super.key});

  @override
  Widget build(BuildContext context) => NoteBox(text);
}

Widget _fieldError(BuildContext context, String error) => FieldError(error);
