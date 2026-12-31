import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_strings.dart';
import 'profile_photo.dart';

/// Turns technical errors into short, friendly messages for the user.
String friendlyErrorMessage(Object error) {
  final raw = error is AuthException ? error.message : error.toString();
  final text = raw.toLowerCase();

  if (text.contains('socketexception') ||
      text.contains('failed host lookup') ||
      text.contains('clientexception') ||
      text.contains('network is unreachable') ||
      text.contains('connection refused') ||
      text.contains('timed out')) {
    return S.current.errNoInternet;
  }

  if (error is AuthException) {
    if (text.contains('invalid login credentials')) {
      return S.current.errLogin;
    }
    if (text.contains('email not confirmed')) {
      return S.current.errVerifyEmail;
    }
    if (text.contains('already registered') || text.contains('already been registered')) {
      return S.current.errEmailExists;
    }
    if (text.contains('error sending') || text.contains('address not authorized')) {
      // Usually the project is still using Supabase's default email
      // service, which only delivers to project team members.
      return S.current.errSendEmail;
    }
    if (text.contains('rate limit') || error.statusCode == '429') {
      return S.current.errRateLimit;
    }
    if (text.contains('expired') || (text.contains('invalid') && text.contains('token'))) {
      return S.current.errBadCode;
    }
    if (text.contains('different from the old password')) {
      return S.current.errSamePassword;
    }
    if (text.contains('password')) {
      return S.current.errWeakPassword;
    }
    if (text.contains('database error saving new user')) {
      return S.current.errCreateProfile;
    }
    return error.message;
  }

  if (error is UnreadablePhotoException) return S.current.errPhoto;

  if (error is StorageException) {
    debugPrint('[SemSaver] Storage error ${error.statusCode}: ${error.message}');
    return text.contains('bucket not found') ? S.current.errDatabaseUpdate : S.current.errLoadSave;
  }

  if (error is PostgrestException) {
    // Full details for the developer (shown in the `flutter run` terminal).
    debugPrint('[SemSaver] Database error ${error.code}: ${error.message}');
    if (isMissingSchemaError(error)) {
      return S.current.errDatabaseUpdate;
    }
    if (error.code == '42501') {
      return S.current.errPermission;
    }
    return S.current.errLoadSave;
  }

  return S.current.errGeneric;
}

/// True when the app expects a column, table or function that the database
/// does not have yet (a migration has not been run).
bool isMissingSchemaError(PostgrestException error) {
  final code = error.code ?? '';
  final message = error.message.toLowerCase();
  return code == '42703' || // undefined column
      code == '42P01' || // undefined table
      code == '42883' || // undefined function
      code == 'PGRST202' || // function not found in schema cache
      code == 'PGRST204' || // column not found in schema cache
      (message.contains('does not exist') && (message.contains('column') || message.contains('relation')));
}
