import 'dart:ui';

class TodoScheduleItem {
  final int? id;
  final String startTime;
  final String endTime;
  final String date;
  final String title;
  final String location;
  final String owner;

  Color get cardColor {
    try {
      final now = DateTime.now();
      final start = DateTime.parse('$date $startTime:00');
      final end = DateTime.parse('$date $endTime:00');
      
      if (now.isAfter(end)) {
        return const Color(0xFFC74545); // Red
      } else if (now.isBefore(start)) {
        return const Color(0xFF9C45C7); // Purple
      } else {
        return const Color(0xFF45C75E); // Green
      }
    } catch (e) {
      return const Color(0xFF459CC7);
    }
  }

  const TodoScheduleItem({
    this.id,
    required this.startTime,
    required this.endTime,
    required this.date,
    required this.title,
    required this.location,
    required this.owner,
  });

  TodoScheduleItem copyWith({
    int? id,
    String? startTime,
    String? endTime,
    String? date,
    String? title,
    String? location,
    String? owner,
  }) {
    return TodoScheduleItem(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      date: date ?? this.date,
      title: title ?? this.title,
      location: location ?? this.location,
      owner: owner ?? this.owner,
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
