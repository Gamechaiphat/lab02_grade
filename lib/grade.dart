// Lab L2 · grade logic. Pure Dart: no widgets, so it is easy to trace and
// to unit-test (test/grade_test.dart).

/// Grade for [score] on the COE67-332 scale:
/// A 80–100 · B+ 75–<80 · B 70–<75 · C+ 65–<70 · C 60–<65 ·
/// D+ 55–<60 · D 50–<55 · F below 50.
/// Throws a [RangeError] when [score] is outside 0–100.
String gradeFor(double score) {
  if (score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }
  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';
  return 'F';
}

/// One student's result.
class Student {
  const Student({required this.name, required this.score, this.nickname});

  final String name;
  final double score;

  /// Optional: may be null.
  final String? nickname;

  /// The nickname, or the full name when there is no nickname.
  String get displayName => nickname ?? name;

  String get grade => gradeFor(score);
}

/// Mean score of [students]; 0 for an empty list.
double average(List<Student> students) {
  if (students.isEmpty) return 0;
  var total = 0.0;
  for (final s in students) {
    total += s.score;
  }
  return total / students.length;
}
