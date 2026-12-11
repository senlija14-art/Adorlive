
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  ProfileService._();

  static final SupabaseClient _client =
      Supabase.instance.client;

  static String get currentUserId {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw const AuthException('User is not logged in.');
    }

    return user.id;
  }

  // Get the logged-in user's profile.
  static Future<Map<String, dynamic>> getMyProfile() async {
    final profile = await _client
        .from('profiles')
        .select()
        .eq('id', currentUserId)
        .single();

    return profile;
  }

  // Get another user's public profile.
  static Future<Map<String, dynamic>> getProfile(
    String userId,
  ) async {
    final profile = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();

    return profile;
  }

  // Update the logged-in user's profile.
  static Future<void> updateMyProfile({
    required String displayName,
    required String bio,
    required String country,
    String? avatarUrl,
  }) async {
    final updates = <String, dynamic>{
      'display_name': displayName.trim(),
      'bio': bio.trim(),
      'country': country.trim(),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };

    if (avatarUrl != null) {
      updates['avatar_url'] = avatarUrl;
    }

    await _client
        .from('profiles')
        .update(updates)
        .eq('id', currentUserId);
  }

  // Watch profile changes in real time.
  static Stream<Map<String, dynamic>?> watchMyProfile() {
    return _client
        .from('profiles')
        .stream(primaryKey: ['id'])
        .eq('id', currentUserId)
        .map((rows) => rows.isEmpty ? null : rows.first);
  }
}
