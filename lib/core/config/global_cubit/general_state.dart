import 'package:hulul/core/common/models/home_alert_model.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';

enum LanguageType { arabic, english }

enum GeneralStatus {
  initial,
  loading,
  success,
  failure,
  savedToken,
  gettedTOKEN,
  deletedTOKEN,
  changeLanguage,
  tasksload,
  loggedOut,
  accountDeleted,
}

extension GeneralStateExtension on GeneralState {
  bool get isLoading => status == GeneralStatus.loading;
  bool get isSuccess => status == GeneralStatus.success;
  bool get isFailure => status == GeneralStatus.failure;
  bool get isInitial => status == GeneralStatus.initial;
  bool get isSavedToken => status == GeneralStatus.savedToken;
  bool get isGettedToken => status == GeneralStatus.gettedTOKEN;
  bool get isDeletedToken => status == GeneralStatus.deletedTOKEN;
  bool get isArabic => currentLanguage == LanguageType.arabic;
  bool get isEnglish => currentLanguage == LanguageType.english;
  bool get isChangeLanguage => status == GeneralStatus.changeLanguage;
  bool get isTasksLoaded => status == GeneralStatus.tasksload;
  bool get isLoggedOut =>status == GeneralStatus.loggedOut;
  bool get isAccountDeleted => status == GeneralStatus.accountDeleted;

  bool get hasUser => user != null;
  bool get hasToken => token != null;
  bool get hasAlerts => alerts.isNotEmpty;
  bool get hasTasks => tasks.isNotEmpty;
  int get remainingAlertsCount => alerts.length - currentAlertIndex;
}

class GeneralState {
  final LanguageType currentLanguage;
  final GeneralStatus status;
  final String? errorMessage;
  final UserModel? user;
  final String? token;
  final List<HomeAlertModel> alerts;
  final List<HomeAlertModel> visibleAlerts;
  final int currentAlertIndex;
  final List<TaskItem> tasks;

  const GeneralState({
    this.currentLanguage = LanguageType.arabic,
    this.status = GeneralStatus.initial,
    this.errorMessage,
    this.user,
    this.token,
    this.alerts = const [],
    this.visibleAlerts = const [],
    this.currentAlertIndex = 0,
    this.tasks = const [],
  });

  GeneralState copyWith({
    LanguageType? currentLanguage,
    GeneralStatus? status,
    String? errorMessage,
    UserModel? user,
    String? token,
    List<HomeAlertModel>? alerts,
    List<HomeAlertModel>? visibleAlerts,
    int? currentAlertIndex,
    List<TaskItem>? tasks,
  }) {
    return GeneralState(
      currentLanguage: currentLanguage ?? this.currentLanguage,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      token: token ?? this.token,
      user: user ?? this.user,
      alerts: alerts ?? this.alerts,
      visibleAlerts: visibleAlerts ?? this.visibleAlerts,
      currentAlertIndex: currentAlertIndex ?? this.currentAlertIndex,
      tasks: tasks ?? this.tasks,
    );
  }

  @override
  String toString() {
    return 'GeneralState(currentLanguage: $currentLanguage, status: $status, errorMessage: $errorMessage, token: $token, user: $user, alerts: $alerts, visibleAlerts: $visibleAlerts, currentAlertIndex: $currentAlertIndex, tasks: $tasks)';
  }
}
