class Item {
  final String title;
  final String note;

  Item({required this.title, required this.note});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      title: json['title'] as String,
      note: json['note'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'title': title, 'note': note};
}
