// ■ クラス・コース・枠の定義
class Subject {
  final String id;
  final String name; // 英語、プログラミングなど
  Subject({required this.id, required this.name});
  Map<String, dynamic> toMap() => {'name': name};
}

class Course {
  final String id;
  final String subjectId;
  final String name; // こども英会話、おとな英会話など
  Course({required this.id, required this.subjectId, required this.name});
  Map<String, dynamic> toMap() => {'subjectId': subjectId, 'name': name};
}

class ClassLevel {
  final String id;
  final String courseId;
  final String name; // Starter, Basicなど
  ClassLevel({required this.id, required this.courseId, required this.name});
  Map<String, dynamic> toMap() => {'courseId': courseId, 'name': name};
}

// 実際のレッスンの「枠」定義
class ClassGroup {
  final String id;
  final String levelId;
  final String dayOfWeek; // Tuesday, Saturday
  final String startTime; // 16:25
  final int durationMinutes; // 50
  final int capacity; // 定員

  // ▼ 追加要件: 予約タイプと制限
  final String bookingType; // "fixed"(固定) or "spot"(都度)
  final String spotLimitType; // "unlimited"(制限なし) or "monthly_count"(月回数)
  final int monthlyLimitCount; // 4 (回数制限の場合の数字)

  ClassGroup({
    required this.id,
    required this.levelId,
    required this.dayOfWeek,
    required this.startTime,
    required this.durationMinutes,
    required this.capacity,
    required this.bookingType,
    this.spotLimitType = 'unlimited',
    this.monthlyLimitCount = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'levelId': levelId,
      'dayOfWeek': dayOfWeek,
      'startTime': startTime,
      'durationMinutes': durationMinutes,
      'capacity': capacity,
      'bookingType': bookingType,
      'spotLimitType': spotLimitType,
      'monthlyLimitCount': monthlyLimitCount,
    };
  }
}