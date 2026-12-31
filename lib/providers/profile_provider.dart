import 'package:flutter/foundation.dart';

import '../l10n/app_strings.dart';
import '../models/student_profile.dart';
import '../repositories/profile_photo_repository.dart';
import '../repositories/profile_repository.dart';
import '../utils/error_messages.dart';
import '../utils/profile_photo.dart';

/// Holds the signed-in student's profile for every screen that needs it
/// (Home greeting, Profile tab, Edit Profile).
class ProfileProvider extends ChangeNotifier {
  ProfileProvider({ProfileRepository? repository, ProfilePhotoRepository? photos})
      : _repository = repository ?? ProfileRepository(),
        _photos = photos ?? ProfilePhotoRepository();

  final ProfileRepository _repository;
  final ProfilePhotoRepository _photos;

  StudentProfile? _profile;
  bool _isLoading = false;
  String? _error;
  String? _loadedUserId;

  Uint8List? _photo;
  String? _photoPath; // the path _photo was loaded from

  /// The student's own photo, or null (none, or not loaded: show the cat or
  /// the initials).
  Uint8List? get photo => _profile?.photoPath != null && _profile?.photoPath == _photoPath ? _photo : null;

  StudentProfile? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Loads the profile once per signed-in user.
  Future<void> loadFor(String userId) async {
    if (_loadedUserId == userId && (_profile != null || _isLoading)) return;
    _loadedUserId = userId;
    await refresh();
  }

  Future<void> refresh() async {
    final requestedFor = _loadedUserId;
    _isLoading = true;
    _error = null;
    notifyListeners();

    StudentProfile? result;
    String? error;
    try {
      result = await _repository.fetchCurrentProfile();
      if (result == null) error = S.current.profileNotFound;
    } catch (e) {
      error = friendlyErrorMessage(e);
    }

    // The user may have logged out while the request was running.
    if (requestedFor != _loadedUserId) return;

    _profile = result;
    _error = error;
    _isLoading = false;
    notifyListeners();
    await _loadPhoto();
  }

  /// Downloads the photo when it changed. Without internet the student simply
  /// sees their cat or initials, so an error is not shown.
  Future<void> _loadPhoto() async {
    final path = _profile?.photoPath;
    if (path == null || path == _photoPath) return;
    try {
      final bytes = await _photos.download(path);
      if (_profile?.photoPath != path) return; // changed or logged out meanwhile
      _photo = bytes;
      _photoPath = path;
      notifyListeners();
    } catch (e) {
      debugPrint('[SemSaver] Profile photo not loaded: $e');
    }
  }

  /// Makes [bytes] (any picture) the profile photo. Throws on failure.
  Future<void> setPhoto(Uint8List bytes) async {
    final userId = _profile?.id;
    if (userId == null) return;
    final png = await squareProfilePhoto(bytes);
    final path = await _photos.save(png);
    if (_profile?.id != userId) return; // logged out meanwhile
    _photo = png;
    _photoPath = path;
    _profile = _profile!.withPhoto(path);
    notifyListeners();
  }

  /// Removes the photo; the cat or the initials are shown again.
  Future<void> removePhoto() async {
    if (_profile?.photoPath == null) return;
    await _photos.remove();
    _photo = null;
    _photoPath = null;
    _profile = _profile?.withPhoto(null);
    notifyListeners();
  }

  /// Saves the chosen cat avatar (null = initials) and removes the student's
  /// own photo, if any. Throws on failure.
  Future<void> setAvatar(String? key) async {
    final current = _profile;
    if (current == null) return;
    await _repository.setAvatar(key);
    _profile = current.withAvatar(key);
    notifyListeners();
    await removePhoto();
  }

  /// Saves changes. Throws so the screen can show the error message.
  Future<void> save(StudentProfile updated) async {
    _profile = await _repository.updateProfile(updated);
    notifyListeners();
  }

  /// Called on logout so the next user never sees old data.
  void clear() {
    _profile = null;
    _photo = null;
    _photoPath = null;
    _error = null;
    _isLoading = false;
    _loadedUserId = null;
    notifyListeners();
  }
}
