/// Everything shown on the digital ID card.
class Student {
  const Student({
    required this.fullName,
    required this.matricNumber,
    required this.department,
    required this.level,
    required this.bio,
    required this.email,
    required this.phone,
    required this.github,
    this.photoAsset,
  });

  final String fullName;
  final String matricNumber;
  final String department;
  final String level;
  final String bio;
  final String email;
  final String phone;
  final String github;

  /// Optional asset path, e.g. `assets/me.jpg`. Initials are shown without it.
  final String? photoAsset;

  /// There is no matric number here because students cannot change it.
  Student copyWith({
    String? fullName,
    String? department,
    String? level,
    String? bio,
    String? email,
    String? phone,
    String? github,
  }) => Student(
    fullName: fullName ?? this.fullName,
    matricNumber: matricNumber,
    department: department ?? this.department,
    level: level ?? this.level,
    bio: bio ?? this.bio,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    github: github ?? this.github,
    photoAsset: photoAsset,
  );

  /// First letters of the first two names, e.g. "Ada Obi" -> "AO".
  String get initials => fullName
      .trim()
      .split(RegExp(r'\s+'))
      .where((name) => name.isNotEmpty)
      .take(2)
      .map((name) => name[0].toUpperCase())
      .join();
}
