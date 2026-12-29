import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/student.dart';

/// Keeps the student's edits on the device.
///
/// The matric number is never saved, so it always comes from the original
/// details and cannot be changed in the app.
class ProfileStore {
  static const _storageKey = 'profile';

  Future<Student> load(Student original) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_storageKey);
    if (saved == null) return original;
    final json = jsonDecode(saved) as Map<String, dynamic>;
    return original.copyWith(
      fullName: json['fullName'] as String?,
      department: json['department'] as String?,
      level: json['level'] as String?,
      bio: json['bio'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      github: json['github'] as String?,
    );
  }

  Future<void> save(Student student) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _storageKey,
      jsonEncode({
        'fullName': student.fullName,
        'department': student.department,
        'level': student.level,
        'bio': student.bio,
        'email': student.email,
        'phone': student.phone,
        'github': student.github,
      }),
    );
  }
}
