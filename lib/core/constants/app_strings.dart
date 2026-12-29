import 'package:flutter/material.dart';
import 'package:hulul/core/common/models/track_status.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/l10n/app_localizations.dart';
import 'package:hulul/core/theme/app_colors.dart';

class AppStrings {
  static AppStrings? _instance;

  // Localization instance
  late AppLocalizations _l10n;

  // Private constructor
  AppStrings._();

  // Factory constructor
  static AppStrings get instance {
    if (_instance == null) {
      throw Exception(
        "AppStrings not initialized. Call AppStrings.init(context) first.",
      );
    }
    return _instance!;
  }

  // Initialize with context
  static void init(BuildContext context) {
    _instance ??= AppStrings._();
    _instance!._l10n = AppLocalizations.of(context)!;
  }

  String get activateYourAccount => _l10n.activateYourAccount;
  String get active => _l10n.active;
  String get alreadyHaveAccount => _l10n.alreadyHaveAccount;
  String get and => _l10n.and;
  String get bad => _l10n.bad;
  String get completeTasks => _l10n.completeTasks;
  String get contractEndAlert => _l10n.contractEndAlert;
  String get createAccount => _l10n.createAccount;
  String get createPasswordSubtitle => _l10n.createPasswordSubtitle;
  String get createPasswordTitle => _l10n.createPasswordTitle;
  String get done => _l10n.done;
  String get dontHaveAnAccount => _l10n.dontHaveAnAccount;
  String get editProfileTitle => _l10n.editProfileTitle;
  String get email => _l10n.email;
  String get emailHint => _l10n.emailHint;
  String get employee => _l10n.employee;
  String get enterIdNumber => _l10n.enterIdNumber;
  String get enterVerificationCode => _l10n.enterVerificationCode;
  String get forgotPassword => _l10n.forgotPassword;
  String get fullName => _l10n.fullName;
  String get fullNameHint => _l10n.fullNameHint;
  String get good => _l10n.good;
  String get goodMorning => _l10n.goodMorning;
  String get hey => _l10n.hey;
  String get idNumber => _l10n.idNumber;
  String get idNumberHint => _l10n.idNumberHint;
  String get languageCode => _l10n.localeName;
  String get loginSubTitle => _l10n.loginSubTitle;
  String get noEmployee => _l10n.noEmployee;
  String get noUndertakingsAvailable => _l10n.noUndertakingsAvailable;
  String get minimumLenght => _l10n.minimumLenght;
  String get mobileNumber => _l10n.mobileNumber;
  String get mobileNumberHint => _l10n.mobileNumberHint;
  String get newPassword => _l10n.newPassword;
  String get optional => _l10n.optional;
  String get saveChanges => _l10n.saveChanges;
  String get nationalId => _l10n.nationalId;
  String get thereIsNoPaymentsHistory => _l10n.thereIsNoPaymentsHistory;
  String get updatePersonalInfo => _l10n.updatePersonalInfo;

  String get next => _l10n.next;
  String get noTasksTillNow => _l10n.noTasksTillNow;
  String get numberCopied => _l10n.numberCopied;
  String get onboardingSubtitle1 => _l10n.onboardingSubtitle1;
  String get onboardingSubtitle2 => _l10n.onboardingSubtitle2;
  String get onboardingSubtitle3 => _l10n.onboardingSubtitle3;
  String get onboardingTitle1 => _l10n.onboardingTitle1;
  String get onboardingTitle2 => _l10n.onboardingTitle2;
  String get onboardingTitle3 => _l10n.onboardingTitle3;
  String get password => _l10n.password;
  String get passwordHint => _l10n.passwordHint;
  String get passwordRuleCapital => _l10n.passwordRuleCapital;
  String get passwordRuleLength => _l10n.passwordRuleLength;
  String get phoneNumber => _l10n.phoneNumber;
  String get privacyPolicy => _l10n.privacyPolicy;
  String get rememberMe => _l10n.rememberMe;
  String get requestService => _l10n.requestService;
  String get resendCode => _l10n.resendCode;
  String get reset => _l10n.reset;
  String get resetYourPassword => _l10n.resetYourPassword;
  String get retypeNewPassword => _l10n.retypeNewPassword;
  String get saveNewPassword => _l10n.saveNewPassword;
  String get signIn => _l10n.signIn;
  String get signUpAgreement => _l10n.signUpAgreement;
  String get termsOfUse => _l10n.termsOfUse;
  String get to => _l10n.to;
  String get toYourAccount => _l10n.toYourAccount;
  String get tryAgain => _l10n.tryAgain;
  String get updateAccount => _l10n.updateAccount;
  String get validatorEmptyField => _l10n.validatorEmptyField;
  String get validatorEnterEmail => _l10n.validatorEnterEmail;
  String get validatorEnterPassword => _l10n.validatorEnterPassword;
  String get validatorInvalidEmail => _l10n.validatorInvalidEmail;
  String get validatorInvalidNumber => _l10n.validatorInvalidNumber;
  String get validatorInvalidPhone => _l10n.validatorInvalidPhone;
  String get validatorPasswordTooShort => _l10n.validatorPasswordTooShort;
  String get verficationDescription => _l10n.verficationDescription;
  String get verificationSuccess => _l10n.verificationSuccess;
  String get verificationTitle => _l10n.verificationTitle;
  String get verify => _l10n.verify;
  String get yourAccount => _l10n.yourAccount;
  String get yourPassword => _l10n.yourPassword;
  String get abourOffer => _l10n.abourOffer;
  String get calendar => _l10n.calendar;
  String get home => _l10n.home;
  String get maintanceOffers => _l10n.maintanceOffers;
  String get offers => _l10n.offers;
  String get orders => _l10n.orders;
  String get settings => _l10n.settings;
  String get showDetails => _l10n.showDetails;
  String get cleaningServices => _l10n.cleaningServices;
  String get complete => _l10n.complete;
  String get noOrdersTillNow => _l10n.noOrdersTillNow;
  String get ordersNotStart => _l10n.ordersNotStart;
  String get pendingList => _l10n.pendingList;
  String get day => _l10n.day;
  String get week => _l10n.week;
  String get month => _l10n.month;
  String get employeeComing => _l10n.employeeComing;
  String get noCalendarThisDay => _l10n.noCalendarThisDay;
  String get dueDate => _l10n.dueDate;
  String get overdue => _l10n.overdue;

  String get trackOrder => _l10n.trackOrder;
  String get visitationCancel => _l10n.visitationCancel;
  String get visited => _l10n.visited;
  String get arrivalTime => _l10n.arrivalTime;
  String get employeeArrive => _l10n.employeeArrive;
  String get finishTask => _l10n.finishTask;
  String get requestedTask => _l10n.requestedTask;
  String get min => _l10n.min;
  String get acceptConditions => _l10n.acceptConditions;
  String get addImage => _l10n.addImage;
  String get arabic => _l10n.arabic;
  String get browse => _l10n.browse;
  String get callCenter => _l10n.callCenter;
  String get camera => _l10n.camera;
  String get gallery => _l10n.gallery;
  String get chooseImageSource => _l10n.chooseImageSource;
  String get cancel => _l10n.cancel;
  String get chooseInterval => _l10n.chooseInterval;
  String get chooseOrderLocation => _l10n.chooseOrderLocation;
  String get confirm => _l10n.confirm;
  String get darkMode => _l10n.darkMode;
  String get deleteAccount => _l10n.deleteAccount;
  String get english => _l10n.english;
  String get enterOrderDetails => _l10n.enterOrderDetails;
  String get enterorderName => _l10n.enterorderName;
  String get enterOtherPhoneNumber => _l10n.enterOtherPhoneNumber;
  String get fingerPrint => _l10n.fingerPrint;
  String get imageAfter => _l10n.imageAfter;
  String get imageBefore => _l10n.imageBefore;
  String get insuranceAlertSubtitle => _l10n.insuranceAlertSubtitle;
  String get language => _l10n.language;
  String get currentPassword => _l10n.currentPassword;
  String get left => _l10n.left;
  String get location => _l10n.location;
  String get logout => _l10n.logout;
  String get maintenanceServices => _l10n.maintenanceServices;
  String get manualReports => _l10n.manualReports;
  String get notificationActivate => _l10n.notificationActivate;
  String get notificationNotActivate => _l10n.notificationNotActivate;
  String get notifications => _l10n.notifications;
  String get noNotifications => _l10n.noNotifications;
  String get noUnderTakingsTillNow => _l10n.noUnderTakingsTillNow;
  String get order => _l10n.order;
  String get orderDate => _l10n.orderDate;
  String get paymentType => _l10n.paymentType;
  String get personalData => _l10n.personalData;
  String get orderDetails => _l10n.orderDetails;
  String get changePassword => _l10n.changePassword;
  String get orderImages => _l10n.orderImages;
  String get orderName => _l10n.orderName;
  String get orderSendSuccessfully => _l10n.orderSendSuccessfully;
  String get otherPhoneNumber => _l10n.otherPhoneNumber;
  String get paid => _l10n.paid;
  String get payment => _l10n.payment;
  String get payments => _l10n.payments;
  String get payNow => _l10n.payNow;
  String get pendingOrders => _l10n.pendingOrders;
  String get pleaseEnterPassword => _l10n.pleaseEnterPassword;
  String get rateService => _l10n.rateService;
  String get retypePassword => _l10n.retypePassword;
  String get save => _l10n.save;
  String get selectLocation => _l10n.selectLocation;
  String get serviceDetails => _l10n.serviceDetails;
  String get serviceRating => _l10n.serviceRating;
  String get taskDetails => _l10n.taskDetails;
  String get taskRating => _l10n.taskRating;
  String get tasksOutOfInsurance => _l10n.tasksOutOfInsurance;
  String get totalNeedToPay => _l10n.totalNeedToPay;
  String get trackEmployee => _l10n.trackEmployee;
  String get underTakings => _l10n.underTakings;
  String get unlessOneImage => _l10n.unlessOneImage;
  String get unlessOneInterval => _l10n.unlessOneInterval;
  String get youAreOutOfInsurance => _l10n.youAreOutOfInsurance;
  String get passwordDoesNotMatch => _l10n.passwordDoesNotMatch;
  String get enterOtp => _l10n.enterOtp;
  String get otpIsIncorrect => _l10n.otpIsIncorrect;
  String get taskPending => _l10n.task_pending;
  String get taskWaiting => _l10n.task_waiting;
  String get taskOnTheWay => _l10n.task_onTheWay;
  String get taskArrived => _l10n.task_arrived;
  String get taskInProgress => _l10n.task_inProgress;
  String get taskCompleted => _l10n.task_completed;
  String get taskOnHold => _l10n.task_onHold;
  String get taskCancelled => _l10n.task_cancelled;
  String get taskLate => _l10n.task_late;
  String get rateNow => _l10n.rateNow;
  String get areYouSureDeleteAccount => _l10n.areYouSureDeleteAccount;
  String get areYouSureLogout => _l10n.areYouSureLogout;
  String get contiune => _l10n.contiune;
  String get selectLanguage => _l10n.selectLanguage;
  String get more => _l10n.more;
  String get type => _l10n.type;
  String get enterServiceType => _l10n.enterServiceType;
  String get buildingData => _l10n.buildingData;
  String get buildingName => _l10n.buildingName;
  String get buildingType => _l10n.buildingType;
  String get cityDistrict => _l10n.cityDistrict;
  String get address => _l10n.address;
  String get complaints => _l10n.complaints;
  String get noComplaints => _l10n.noComplaints;
  String get createComplaint => _l10n.createComplaint;
  String get subject => _l10n.subject;
  String get description => _l10n.description;
  String get ticketNumber => _l10n.ticketNumber;
  String get priority => _l10n.priority;
  String get submit => _l10n.submit;
  String get reply => _l10n.reply;
  String get low => _l10n.low;
  String get medium => _l10n.medium;
  String get high => _l10n.high;
  String get urgent => _l10n.urgent;
  String get general => _l10n.general;
  String get service => _l10n.service;
  String get rating => _l10n.rating;
  String get selectAttachment => _l10n.selectAttachment;
  String get complaintCreated => _l10n.complaintCreated;
  String get replySent => _l10n.replySent;
  String get adminResponse => _l10n.adminResponse;
  String get complaintDetails => _l10n.complaintDetails;
  String get signatureAdded => _l10n.signatureAdded;
  String get deleteSignature => _l10n.deleteSignature;
  String get viewUndertaking => _l10n.viewUndertaking;
  String get acceptUndertaking => _l10n.acceptUndertaking;
  String get rejectUndertaking => _l10n.rejectUndertaking;
  String get pleaseSignFirst => _l10n.pleaseSignFirst;
  String get confirmAcceptance => _l10n.confirmAcceptance;
  String get confirmRejection => _l10n.confirmRejection;
  String get rejectionReason => _l10n.rejectionReason;
  String get writeRejectionReason => _l10n.writeRejectionReason;
  String get signatureAddedSuccessfully => _l10n.signatureAddedSuccessfully;
  String get errorAddingSignature => _l10n.errorAddingSignature;
  String get tapToSignHint => _l10n.tapToSignHint;
  String get addYourSignature => _l10n.addYourSignature;
  String get drawYourSignature => _l10n.drawYourSignature;
  String get clear => _l10n.clear;
  String get saveSignature => _l10n.saveSignature;
  String get undertakingAccepted => _l10n.undertakingAccepted;
  String get undertakingRejected => _l10n.undertakingRejected;
  String get undertakingPending => _l10n.undertakingPending;
  String get undertakingCompleted => _l10n.undertakingCompleted;

  String contractExpire(int days) => _l10n.contract_expire(days);
  String paymentDue(int days) => _l10n.payment_due(days);

  String taskPendingAlert(String title) => _l10n.task_pending_alert(title);
  String taskWaitingAlert(String title) => _l10n.task_waiting_alert(title);
  String taskOnTheWayAlert(String title) => _l10n.task_on_the_way_alert(title);
  String taskArrivedAlert(String title) => _l10n.task_arrived_alert(title);
  String taskInProgressAlert(String title) =>
      _l10n.task_in_progress_alert(title);

  static const String darkMapStyle = '''
  [
    {"elementType":"geometry","stylers":[{"color":"#242f3e"}]},
    {"elementType":"labels.text.fill","stylers":[{"color":"#746855"}]},
    {"elementType":"labels.text.stroke","stylers":[{"color":"#242f3e"}]},
    {"featureType":"administrative.locality","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"poi","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#263c3f"}]},
    {"featureType":"poi.park","elementType":"labels.text.fill","stylers":[{"color":"#6b9a76"}]},
    {"featureType":"road","elementType":"geometry","stylers":[{"color":"#38414e"}]},
    {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#212a37"}]},
    {"featureType":"road","elementType":"labels.text.fill","stylers":[{"color":"#9ca5b3"}]},
    {"featureType":"road.highway","elementType":"geometry","stylers":[{"color":"#746855"}]},
    {"featureType":"road.highway","elementType":"geometry.stroke","stylers":[{"color":"#1f2835"}]},
    {"featureType":"road.highway","elementType":"labels.text.fill","stylers":[{"color":"#f3d19c"}]},
    {"featureType":"transit","elementType":"geometry","stylers":[{"color":"#2f3948"}]},
    {"featureType":"transit.station","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"water","elementType":"geometry","stylers":[{"color":"#17263c"}]},
    {"featureType":"water","elementType":"labels.text.fill","stylers":[{"color":"#515c6d"}]},
    {"featureType":"water","elementType":"labels.text.stroke","stylers":[{"color":"#17263c"}]}
  ]
  ''';
}

enum TaskStatus {
  pending,
  waiting,
  onTheWay,
  arrived,
  inProgress,
  completed,
  onHold,
  cancelled,
  late,
}

extension TaskStatusExtension on TaskStatus {
  String get title {
    switch (this) {
      case TaskStatus.pending:
        return "pending";
      case TaskStatus.waiting:
        return "waiting";
      case TaskStatus.onTheWay:
        return "on_the_way";
      case TaskStatus.arrived:
        return "arrived";
      case TaskStatus.inProgress:
        return "in_progress";
      case TaskStatus.completed:
        return "completed";
      case TaskStatus.onHold:
        return "on_hold";
      case TaskStatus.cancelled:
        return "cancelled";
      case TaskStatus.late:
        return "late";
    }
  }

  String get text {
    switch (this) {
      case TaskStatus.pending:
        return AppStrings.instance.taskPending;
      case TaskStatus.waiting:
        return AppStrings.instance.taskWaiting;
      case TaskStatus.onTheWay:
        return AppStrings.instance.taskOnTheWay;
      case TaskStatus.arrived:
        return AppStrings.instance.taskArrived;
      case TaskStatus.inProgress:
        return AppStrings.instance.taskInProgress;
      case TaskStatus.completed:
        return AppStrings.instance.taskCompleted;
      case TaskStatus.onHold:
        return AppStrings.instance.taskOnHold;
      case TaskStatus.cancelled:
        return AppStrings.instance.taskCancelled;
      case TaskStatus.late:
        return AppStrings.instance.taskLate;
    }
  }

  static TaskStatus fromString(String status) {
    switch (status) {
      case 'pending':
        return TaskStatus.pending;
      case 'waiting':
        return TaskStatus.waiting;
      case 'on_the_way':
        return TaskStatus.onTheWay;
      case 'arrived':
        return TaskStatus.arrived;
      case 'in_progress':
        return TaskStatus.inProgress;
      case 'completed':
        return TaskStatus.completed;
      case 'on_hold':
        return TaskStatus.onHold;
      case 'cancelled':
        return TaskStatus.cancelled;
      case 'late':
        return TaskStatus.late;
      default:
        throw Exception('Unknown TaskStatus: $status');
    }
  }

  Color get color {
    switch (this) {
      case TaskStatus.pending:
        return AppColors.orange;
      case TaskStatus.waiting:
        return AppColors.warning;
      case TaskStatus.onTheWay:
        return AppColors.info;
      case TaskStatus.arrived:
        return AppColors.greenSuccess;
      case TaskStatus.inProgress:
        return AppColors.purple;
      case TaskStatus.completed:
        return AppColors.greenSuccess;
      case TaskStatus.onHold:
        return AppColors.grey;
      case TaskStatus.cancelled:
        return AppColors.gradientOrangeDark;
      case TaskStatus.late:
        return AppColors.gradientOrangeDark;
    }
  }
}
