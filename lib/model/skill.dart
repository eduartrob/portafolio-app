import 'dart:ui';

/// Model representing a technical skill
class Skill {
  final String name;
  final Color color;

  const Skill({
    required this.name,
    required this.color,
  });

  /// Predefined skills for the portfolio
  static const List<Skill> defaultSkills = [
    Skill(name: 'Flutter', color: Color(0xFF02569B)),
    Skill(name: 'Dart', color: Color(0xFF00B4AB)),
    Skill(name: 'JavaScript', color: Color(0xFFF1E05A)),
    Skill(name: 'TypeScript', color: Color(0xFF3178C6)),
    Skill(name: 'Python', color: Color(0xFF3572A5)),
    Skill(name: 'Node.js', color: Color(0xFF339933)),
    Skill(name: 'Docker', color: Color(0xFF2496ED)),
    Skill(name: 'AWS', color: Color(0xFFFF9900)),
  ];
}
