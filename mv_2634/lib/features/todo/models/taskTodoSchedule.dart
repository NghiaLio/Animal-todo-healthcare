import 'dart:ui';

class TodoScheduleItem {
  final int? id;
  final String startTime;
  final String endTime;
  final String date;
  final String title;
  final String location;
  final String owner;
  final Color cardColor;

  const TodoScheduleItem({
    this.id,
    required this.startTime,
    required this.endTime,
    required this.date,
    required this.title,
    required this.location,
    required this.owner,
    required this.cardColor,
  });

  TodoScheduleItem copyWith({
    int? id,
    String? startTime,
    String? endTime,
    String? date,
    String? title,
    String? location,
    String? owner,
    Color? cardColor,
  }) {
    return TodoScheduleItem(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      date: date ?? this.date,
      title: title ?? this.title,
      location: location ?? this.location,
      owner: owner ?? this.owner,
      cardColor: cardColor ?? this.cardColor,
    );
  }

  factory TodoScheduleItem.fromJson(Map<String, dynamic> json) {
    return TodoScheduleItem(
      id: json['id'],
      startTime: json['startTime'],
      endTime: json['endTime'],
      date: json['date'],
      title: json['title'],
      location: json['location'],
      owner: json['owner'],
      cardColor: Color(json['cardColor']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'startTime': startTime,
      'endTime': endTime,
      'date': date,
      'title': title,
      'location': location,
      'owner': owner,
      'cardColor': cardColor.value,
    };
  }
}
