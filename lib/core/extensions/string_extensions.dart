extension StringX on String? {
  String get initials {
    final s = this?.trim() ?? '';
    return s.isEmpty ? '?' : s[0].toUpperCase();
  }
}
