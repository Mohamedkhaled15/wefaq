import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/profile_draft_model.dart';

abstract interface class ProfileDraftLocalDataSource {
  Future<ProfileDraftModel?> read();

  Future<void> write(ProfileDraftModel model);

  Future<void> clear();
}

class ProfileDraftLocalDataSourceImpl implements ProfileDraftLocalDataSource {
  ProfileDraftLocalDataSourceImpl();

  static const String _draftKey = 'wefaq_profile_draft_v1';

  @override
  Future<ProfileDraftModel?> read() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_draftKey);
    if (raw == null || raw.isEmpty) return null;

    final decoded = jsonDecode(raw);
    if (decoded is! Map) return null;
    return ProfileDraftModel.fromJson(Map<String, dynamic>.from(decoded));
  }

  @override
  Future<void> write(ProfileDraftModel model) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_draftKey, jsonEncode(model.toJson()));
  }

  @override
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_draftKey);
  }
}
