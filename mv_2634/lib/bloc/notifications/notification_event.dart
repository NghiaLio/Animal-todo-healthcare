import 'package:equatable/equatable.dart';
import '../../models/notificationItem.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotificationsEvent extends NotificationEvent {}

class AddNotificationEvent extends NotificationEvent {
  final NotificationItem notification;

  const AddNotificationEvent(this.notification);

  @override
  List<Object?> get props => [notification];
}

class UpdateNotificationEvent extends NotificationEvent {
  final NotificationItem notification;

  const UpdateNotificationEvent(this.notification);

  @override
  List<Object?> get props => [notification];
}

class DeleteNotificationEvent extends NotificationEvent {
  final int id;

  const DeleteNotificationEvent(this.id);

  @override
  List<Object?> get props => [id];
}
