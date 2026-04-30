import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hulul/core/common/models/home_alert_model.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/utils/common_build_widgets.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/domain/usecase/get_orders_usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'general_state.dart';

@injectable
class GeneralCubit extends Cubit<GeneralState> {
  final FlutterSecureStorage storage = FlutterSecureStorage();
  static const String _languageKey = 'selected_language';
  final AuthRepository repository;
  final GetOrdersUsecase getOrdersUsecase;

  GeneralCubit(this.repository, this.getOrdersUsecase)
    : super(const GeneralState()) {
    _initLanguage();
  }
  // Add to GeneralCubit class:

  final GlobalKey<AnimatedListState> alertListKey =
      GlobalKey<AnimatedListState>();

  /// Initialize visible alerts (call this after emitting alerts to state)
  void initVisibleAlerts() {
    final alerts = state.alerts;
    final visibleAlerts = alerts.take(2).toList();
    print(
      "ALERTS : ${alerts.length}--------- visiable alerts ${visibleAlerts.length}",
    );

    emit(
      state.copyWith(
        visibleAlerts: visibleAlerts,
        currentAlertIndex: visibleAlerts.length,
        status: GeneralStatus.initial,
      ),
    );

    Future.delayed(Duration(milliseconds: 50), () {
      final listState = alertListKey.currentState;
      if (listState != null && listState.mounted) {
        for (int i = 0; i < visibleAlerts.length; i++) {
          listState.insertItem(i, duration: Duration(milliseconds: 300));
        }
      }
    });

    print("✅ Initialized visible alerts: $visibleAlerts");
  }

  bool isContractExpired() {
    if (state.user?.contract == null) return false;

    final now = DateTime.now();
    final endDate = state.user!.contract.endAt;
    if (endDate == null) return false;
    return endDate.isBefore(now);
  }

  /// Remove alert at index and insert next one if available
  void removeAlertAt(int index) {
    final visible = List<HomeAlertModel>.from(state.visibleAlerts);
    final all = state.alerts;
    int nextIndex = state.currentAlertIndex;

    if (index < 0 || index >= visible.length) return;

    final removed = visible.removeAt(index);
    alertListKey.currentState?.removeItem(
      index,
      (context, animation) => buildRemovedAlert(removed, animation),
      duration: Duration(milliseconds: 300),
    );

    if (nextIndex < all.length) {
      final nextAlert = all[nextIndex];
      visible.insert(index, nextAlert);
      nextIndex++;

      Future.delayed(Duration(milliseconds: 350), () {
        if (alertListKey.currentState?.mounted ?? false) {
          alertListKey.currentState?.insertItem(index);
        }
      });
    }

    emit(
      state.copyWith(
        visibleAlerts: visible,
        currentAlertIndex: nextIndex,
        status: GeneralStatus.initial,
      ),
    );
  }

  Future<void> _initLanguage() async {
    try {
      final savedLanguage = await storage.read(key: _languageKey);
      if (savedLanguage != null) {
        emit(
          state.copyWith(
            currentLanguage:
                savedLanguage == 'ar'
                    ? LanguageType.arabic
                    : LanguageType.english,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> logout(String token) async {
    final response = await repository.logout(token);
    response.fold(
      (l) => emit(
        state.copyWith(status: GeneralStatus.failure, errorMessage: l.message),
      ),
      (r) async {
        await storage.delete(key: 'last_synced_fcm_token');
        emit(
          state.copyWith(
            status: GeneralStatus.loggedOut,
            errorMessage: r.message,
          ),
        );
      },
    );
  }

  Future<void> changeLanguage(LanguageType newLanguage) async {
    try {
      emit(state.copyWith(status: GeneralStatus.loading));

      // Save the new language preference
      await storage.write(
        key: _languageKey,
        value: newLanguage == LanguageType.arabic ? 'ar' : 'en',
      );

      emit(
        state.copyWith(
          currentLanguage: newLanguage,
          status: GeneralStatus.changeLanguage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  static const String _firstInstallKey = 'is_first_install';
  Future<bool> isFirstInstall() async {
    try {
      final isFirstInstall = await storage.read(key: _firstInstallKey);
      return isFirstInstall == null;
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return false;
    }
  }

  Future<void> setFirstInstallState() async {
    try {
      await storage.write(key: _firstInstallKey, value: "true");
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  static const String _loginTokenKey = 'login_token';

  Future<void> saveLoginToken(String token) async {
    try {
      await storage.write(key: _loginTokenKey, value: token);
      emit(state.copyWith(status: GeneralStatus.savedToken, token: token));
      initFcm();
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
          token: token,
        ),
      );
    }
  }

  Future<String?> getLoginToken() async {
    try {
      final token = await storage.read(key: _loginTokenKey);
      emit(state.copyWith(token: token, status: GeneralStatus.gettedTOKEN));
      if (token != null) {
        initFcm();
      }
      return token;
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return null;
    }
  }

  Future<void> deleteLoginToken() async {
    try {
      await storage.delete(key: _loginTokenKey);
      emit(state.copyWith(token: null, status: GeneralStatus.deletedTOKEN));
    } catch (e) {
      emit(
        state.copyWith(
          status: GeneralStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> getUser(String token, String langCode) async {
    final response = await repository.getUser(token, langCode);
    response.fold(
      (l) => emit(
        state.copyWith(status: GeneralStatus.failure, errorMessage: l.message),
      ),
      (r) {
        emit(state.copyWith(status: GeneralStatus.success, user: r.data));
      },
    );
  }

  Future<void> deactivateAccount(String token, String langCode) async {
    emit(state.copyWith(status: GeneralStatus.loading));
    final response = await repository.deactivateAccount(token, langCode);
    response.fold(
      (l) => emit(
        state.copyWith(status: GeneralStatus.failure, errorMessage: l.message),
      ),
      (r) async {
        await storage.delete(key: 'last_synced_fcm_token');
        emit(
          state.copyWith(
            status: GeneralStatus.accountDeleted,
            errorMessage: r.message,
          ),
        );
      },
    );
  }

  Future<void> getTasks(String token, String langCode, String sort) async {
    final response = await getOrdersUsecase(token, langCode, sort);
    response.fold(
      (l) => emit(
        state.copyWith(status: GeneralStatus.failure, errorMessage: l.message),
      ),
      (r) {
        emit(state.copyWith(status: GeneralStatus.tasksload, tasks: r.data));
      },
    );
  }

  void checkContractAlerts() {
    final now = DateTime.now();
    final List<HomeAlertModel> updatedAlerts = [];

    if (state.user?.contract == null) return;

    final endDate = state.user!.contract.endAt;
    if (endDate != null) {
      final daysUntilEnd = endDate.difference(now).inDays;
      if (daysUntilEnd <= 30 && daysUntilEnd > 0) {
        updatedAlerts.add(
          HomeAlertModel(
            AppStrings.instance.contractExpire(daysUntilEnd),
            AppIcons.danger,
            AppColors.gradientOrangeDark,
          ),
        );
      }
    }

    final nextPayment = state.user!.contract.nextPaymentDate;
    if (nextPayment != null) {
      final daysUntilPayment = nextPayment.difference(now).inDays;
      if (daysUntilPayment <= 30 && daysUntilPayment > 0) {
        updatedAlerts.add(
          HomeAlertModel(
            AppStrings.instance.paymentDue(daysUntilPayment),
            AppIcons.sandClock,
            AppColors.gradientOrangeDark,
          ),
        );
      }
    }
    final tasks = state.tasks;
    // Add alerts for pending tasks
    for (var task in tasks.where((task) => task.isPending)) {
      print("###########@@@@########${task}");
      updatedAlerts.add(
        HomeAlertModel(
          AppStrings.instance.taskPendingAlert(task.title),
          AppIcons.sandClock,
          task.status!.color,
        ),
      );
    }

    // Add alerts for waiting tasks
    for (var task in tasks.where((task) => task.isWaiting)) {
      updatedAlerts.add(
        HomeAlertModel(
          AppStrings.instance.taskWaitingAlert(task.title),
          AppIcons.sandClock,
          task.status!.color,
        ),
      );
    }

    // Add alerts for on the way tasks
    for (var task in tasks.where((task) => task.isOnTheWay)) {
      updatedAlerts.add(
        HomeAlertModel(
          AppStrings.instance.taskOnTheWayAlert(task.title),
          AppIcons.onTheWay,
          task.status!.color,
        ),
      );
    }

    // Add alerts for arrived tasks
    for (var task in tasks.where((task) => task.isArrived)) {
      updatedAlerts.add(
        HomeAlertModel(
          AppStrings.instance.taskArrivedAlert(task.title),
          AppIcons.onTheWay,
          task.status!.color,
        ),
      );
    }

    // Add alerts for in progress tasks
    for (var task in tasks.where((task) => task.isInProgress)) {
      updatedAlerts.add(
        HomeAlertModel(
          AppStrings.instance.taskInProgressAlert(task.title),
          AppIcons.inProgress,
          task.status!.color,
        ),
      );
    }

    if (updatedAlerts.isNotEmpty) {
      emit(state.copyWith(alerts: updatedAlerts));
    }
  }

  Locale get currentLocale =>
      state.currentLanguage == LanguageType.arabic
          ? const Locale('ar')
          : const Locale('en');

  bool get isArabic => state.currentLanguage == LanguageType.arabic;
  bool get isSubUser => state.user?.isSub ?? false;

  Future<void> initFcm() async {
    if (state.token == null) return;
    
    try {
      final messaging = FirebaseMessaging.instance;
      
      // Request permission
      await messaging.requestPermission();
      
      // Get initial token
      final fcmToken = await messaging.getToken();
      if (fcmToken != null) {
        await _updateFcmToken(fcmToken);
      }
      
      // Listen to token refresh
      messaging.onTokenRefresh.listen((newToken) {
        _updateFcmToken(newToken);
      });
    } catch (e) {
      print("FCM initialization error: $e");
    }
  }

  Future<void> _updateFcmToken(String fcmToken) async {
    if (state.token == null) return;
    
    try {
      final lastSynced = await storage.read(key: 'last_synced_fcm_token');
      if (lastSynced == fcmToken) {
        debugPrint("🚀 [FCM] Token already synced, skipping.");
        return;
      }

      final langCode = isArabic ? 'ar' : 'en';
      final response = await repository.updateFcmToken(state.token!, fcmToken, langCode);
      
      response.fold(
        (l) => debugPrint("❌ [FCM] Sync failed: ${l.message}"),
        (r) async {
          await storage.write(key: 'last_synced_fcm_token', value: fcmToken);
          debugPrint("✅ [FCM] Token synced successfully.");
        }
      );
    } catch (e) {
      debugPrint("❌ [FCM] Cache error: $e");
    }
  }
}
