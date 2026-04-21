class NotificationItem {
  final int id;
  final String assetIcon;
  final String title;
  final String time;
  final String date;

  NotificationItem({
    required this.id,
    required this.assetIcon,
    required this.title,
    required this.time,
    required this.date,
  });

  NotificationItem copyWith({
    int? id,
    String? assetIcon,
    String? title,
    String? time,
    String? date,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      assetIcon: assetIcon ?? this.assetIcon,
      title: title ?? this.title,
      time: time ?? this.time,
      date: date ?? this.date,
    );
  }

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'],
      assetIcon: json['assetIcon'],
      title: json['title'],
      time: json['time'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'assetIcon': assetIcon,
      'title': title,
      'time': time,
      'date': date,
    };
  }
}