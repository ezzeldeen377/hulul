import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/notifications/data/models/notifications_response.dart';
import 'package:hulul/features/notifications/data/repository/notifications_repository.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:injectable/injectable.dart';

part 'notifications_state.dart';

@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepository repository;

  NotificationsCubit(this.repository) : super(const NotificationsState());

  Future<void> getUnreadCount(String token, String langCode) async {
    final result = await repository.getUnreadCount(token, langCode);
    result.fold(
      (l) => null, // Silently fail for unread count
      (r) => emit(state.copyWith(unreadCount: r.unreadCount)),
    );
  }

  Future<void> getNotifications(String token, String langCode) async {
    emit(state.copyWith(status: NotificationsStatus.loading));
    final result = await repository.getNotifications(token, langCode);
    result.fold(
      (l) => emit(
        state.copyWith(
          status: NotificationsStatus.failure,
          errorMessage: l.message,
        ),
      ),
      (r) {
        if (r.data.notifications.isEmpty) {
          emit(
            state.copyWith(
              status: NotificationsStatus.empty,
              notifications: [],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: NotificationsStatus.success,
              notifications: r.data.notifications,
              unreadCount:
                  0, // Assume reading them clears the count or handle accordingly
            ),
          );
        }
      },
    );
  }

  Future<TaskItem?> getTaskDetails(int id, String token, String langCode) async {
    final result = await repository.getTasks(token, langCode);
    return result.fold(
      (l) => throw Exception(l.message),
      (r) {
        return r.data.firstWhere(
          (element) => element.id == id,
          orElse: () => throw Exception('Task not found'),
        );
      },
    );
  }
}
