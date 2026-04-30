part of 'notifications_cubit.dart';

enum NotificationsStatus { initial, loading, success, empty, failure }

class NotificationsState {
  final NotificationsStatus status;
  final int unreadCount;
  final List<NotificationItem> notifications;
  final String? errorMessage;

  const NotificationsState({
    this.status = NotificationsStatus.initial,
    this.unreadCount = 0,
    this.notifications = const [],
    this.errorMessage,
  });

  NotificationsState copyWith({
    NotificationsStatus? status,
    int? unreadCount,
    List<NotificationItem>? notifications,
    String? errorMessage,
  }) {
    return NotificationsState(
      status: status ?? this.status,
      unreadCount: unreadCount ?? this.unreadCount,
      notifications: notifications ?? this.notifications,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isInitial => status == NotificationsStatus.initial;
  bool get isLoading => status == NotificationsStatus.loading;
  bool get isSuccess => status == NotificationsStatus.success;
  bool get isEmpty => status == NotificationsStatus.empty;
  bool get isFailure => status == NotificationsStatus.failure;
}
