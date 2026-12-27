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

  /// First letters of the first two names, e.g. "Ada Obi" -> "AO".
  String get initials => fullName
      .trim()
      .split(RegExp(r'\s+'))
      .where((name) => name.isNotEmpty)
      .take(2)
      .map((name) => name[0].toUpperCase())
      .join();
}
