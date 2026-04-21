import 'package:equatable/equatable.dart';
import '../../models/notificationItem.dart';

class NotificationState extends Equatable {
  final List<NotificationGroupModel> notificationGroups;
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  const NotificationState({
    this.notificationGroups = const [],
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
  });

  NotificationState copyWith({
    List<NotificationGroupModel>? notificationGroups,
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
  }) {
    return NotificationState(
      notificationGroups: notificationGroups ?? this.notificationGroups,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }

  @override
  List<Object?> get props => [notificationGroups, isLoading, errorMessage, successMessage];
}

// Model to group notifications by date for the UI
class NotificationGroupModel extends Equatable {
  final String date;
  final List<NotificationItem> items;

  const NotificationGroupModel({required this.date, required this.items});

  @override
  List<Object?> get props => [date, items];

  static List<NotificationGroupModel> fromList(List<NotificationItem> items) {
    final Map<String, List<NotificationItem>> grouped = {};
    for (var item in items) {
      if (!grouped.containsKey(item.date)) {
        grouped[item.date] = [];
      }
      grouped[item.date]!.add(item);
    }
    return grouped.entries
        .map((e) => NotificationGroupModel(date: e.key, items: e.value))
        .toList();
  }
}
