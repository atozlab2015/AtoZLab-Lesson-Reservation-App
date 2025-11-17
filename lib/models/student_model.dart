// ■ 生徒データの定義
class Student {
  final String id;
  final String parentId; // 親のID
  
  // ▼ 追加要件: 氏名の分割
  final String lastNameKanji;   // 山田
  final String firstNameKanji;  // 太郎
  final String lastNameKana;    // やまだ
  final String firstNameKana;   // たろう
  final String lastNameRomaji;  // Yamada
  final String firstNameRomaji; // Taro
  
  final DateTime dob; // 生年月日
  final String joinedAt; // 入会年月 (2025-04)
  final List<String> enrolledClassGroupIds; // 固定枠のIDリスト

  Student({
    required this.id,
    required this.parentId,
    required this.lastNameKanji,
    required this.firstNameKanji,
    required this.lastNameKana,
    required this.firstNameKana,
    required this.lastNameRomaji,
    required this.firstNameRomaji,
    required this.dob,
    required this.joinedAt,
    this.enrolledClassGroupIds = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'parentId': parentId,
      'lastNameKanji': lastNameKanji,
      'firstNameKanji': firstNameKanji,
      'lastNameKana': lastNameKana,
      'firstNameKana': firstNameKana,
      'lastNameRomaji': lastNameRomaji,
      'firstNameRomaji': firstNameRomaji,
      'dob': dob.toIso8601String(),
      'joinedAt': joinedAt,
      'enrolledClassGroupIds': enrolledClassGroupIds,
    };
  }
}
