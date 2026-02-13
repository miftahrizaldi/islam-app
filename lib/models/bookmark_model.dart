class BookmarkModel {
  final String type; // 'juz' | 'surah'
  final int number;
  final String title;
  final String subtitle;

  BookmarkModel({
    required this.type,
    required this.number,
    required this.title,
    required this.subtitle,
  });

  Map<String, dynamic> toJson() => {
        'type': type,
        'number': number,
        'title': title,
        'subtitle': subtitle,
      };

  factory BookmarkModel.fromJson(Map<String, dynamic> json) {
    return BookmarkModel(
      type: json['type'],
      number: json['number'],
      title: json['title'],
      subtitle: json['subtitle'],
    );
  }
}
