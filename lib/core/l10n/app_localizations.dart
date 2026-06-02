import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @abourOffer.
  ///
  /// In en, this message translates to:
  /// **'About the offer'**
  String get abourOffer;

  /// No description provided for @acceptConditions.
  ///
  /// In en, this message translates to:
  /// **'Accept Conditions'**
  String get acceptConditions;

  /// No description provided for @acceptUndertaking.
  ///
  /// In en, this message translates to:
  /// **'Accept undertaking'**
  String get acceptUndertaking;

  /// No description provided for @activateYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Activate Your Account'**
  String get activateYourAccount;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get active;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImage;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addYourSignature.
  ///
  /// In en, this message translates to:
  /// **'Add your signature'**
  String get addYourSignature;

  /// No description provided for @adminResponse.
  ///
  /// In en, this message translates to:
  /// **'Admin Response'**
  String get adminResponse;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @areYouSureDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get areYouSureDeleteAccount;

  /// No description provided for @areYouSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureLogout;

  /// No description provided for @arrivalTime.
  ///
  /// In en, this message translates to:
  /// **'Arrival time:'**
  String get arrivalTime;

  /// No description provided for @bad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get bad;

  /// No description provided for @browse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// No description provided for @buildingData.
  ///
  /// In en, this message translates to:
  /// **'Building Data'**
  String get buildingData;

  /// No description provided for @buildingName.
  ///
  /// In en, this message translates to:
  /// **'Building Name'**
  String get buildingName;

  /// No description provided for @buildingType.
  ///
  /// In en, this message translates to:
  /// **'Building Type'**
  String get buildingType;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @callCenter.
  ///
  /// In en, this message translates to:
  /// **'Customer Service'**
  String get callCenter;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password '**
  String get changePassword;

  /// No description provided for @chooseImageSource.
  ///
  /// In en, this message translates to:
  /// **'Choose Image Source'**
  String get chooseImageSource;

  /// No description provided for @chooseInterval.
  ///
  /// In en, this message translates to:
  /// **'Choose repair interval'**
  String get chooseInterval;

  /// No description provided for @chooseOrderLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose service location'**
  String get chooseOrderLocation;

  /// No description provided for @cityDistrict.
  ///
  /// In en, this message translates to:
  /// **'City / District'**
  String get cityDistrict;

  /// No description provided for @cleaningServices.
  ///
  /// In en, this message translates to:
  /// **'Cleaning Services'**
  String get cleaningServices;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @complaintCreated.
  ///
  /// In en, this message translates to:
  /// **'Complaint created successfully'**
  String get complaintCreated;

  /// No description provided for @complaintDetails.
  ///
  /// In en, this message translates to:
  /// **'Complaint Details'**
  String get complaintDetails;

  /// No description provided for @complaints.
  ///
  /// In en, this message translates to:
  /// **'Complaints'**
  String get complaints;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Completed Orders'**
  String get complete;

  /// No description provided for @completeTasks.
  ///
  /// In en, this message translates to:
  /// **'Completed Orders'**
  String get completeTasks;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Confirm acceptance'**
  String get confirmAcceptance;

  /// No description provided for @confirmRejection.
  ///
  /// In en, this message translates to:
  /// **'Confirm rejection'**
  String get confirmRejection;

  /// No description provided for @contiune.
  ///
  /// In en, this message translates to:
  /// **'contiune'**
  String get contiune;

  /// No description provided for @contract_expire.
  ///
  /// In en, this message translates to:
  /// **'Your contract will expire in {days} days'**
  String contract_expire(Object days);

  /// No description provided for @contractEndAlert.
  ///
  /// In en, this message translates to:
  /// **'30 days left until the contract ends'**
  String get contractEndAlert;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @createComplaint.
  ///
  /// In en, this message translates to:
  /// **'Create New Complaint'**
  String get createComplaint;

  /// No description provided for @createPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password and make sure you remember it'**
  String get createPasswordSubtitle;

  /// No description provided for @createPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createPasswordTitle;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'current password '**
  String get currentPassword;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Toggle Theme'**
  String get darkMode;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteSignature.
  ///
  /// In en, this message translates to:
  /// **'Delete signature'**
  String get deleteSignature;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAnAccount;

  /// No description provided for @drawYourSignature.
  ///
  /// In en, this message translates to:
  /// **'Draw your signature in the space below'**
  String get drawYourSignature;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get emailHint;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @employeeArrive.
  ///
  /// In en, this message translates to:
  /// **'The employee has arrived to you'**
  String get employeeArrive;

  /// No description provided for @employeeComing.
  ///
  /// In en, this message translates to:
  /// **'The employee is on the way to you'**
  String get employeeComing;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @enterIdNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your ID number'**
  String get enterIdNumber;

  /// No description provided for @enterOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter fault details'**
  String get enterOrderDetails;

  /// No description provided for @enterorderName.
  ///
  /// In en, this message translates to:
  /// **'Enter fault name'**
  String get enterorderName;

  /// No description provided for @enterOtherPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterOtherPhoneNumber;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterOtp;

  /// No description provided for @enterServiceType.
  ///
  /// In en, this message translates to:
  /// **'Enter service type'**
  String get enterServiceType;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter code'**
  String get enterVerificationCode;

  /// No description provided for @errorAddingSignature.
  ///
  /// In en, this message translates to:
  /// **'Error adding signature'**
  String get errorAddingSignature;

  /// No description provided for @fingerPrint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get fingerPrint;

  /// No description provided for @finishTask.
  ///
  /// In en, this message translates to:
  /// **'The task has been completed'**
  String get finishTask;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get fullNameHint;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get good;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'👋 Good Morning'**
  String get goodMorning;

  /// No description provided for @hey.
  ///
  /// In en, this message translates to:
  /// **'Hey,'**
  String get hey;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @idNumber.
  ///
  /// In en, this message translates to:
  /// **'ID Number'**
  String get idNumber;

  /// No description provided for @idNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your ID number'**
  String get idNumberHint;

  /// No description provided for @imageAfter.
  ///
  /// In en, this message translates to:
  /// **'Fault image after repair:'**
  String get imageAfter;

  /// No description provided for @imageBefore.
  ///
  /// In en, this message translates to:
  /// **'Fault image before repair:'**
  String get imageBefore;

  /// No description provided for @insuranceAlertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We offer building and company cleaning using the latest equipment and safe detergents to ensure clean external facades, remove dust and dirt buildup, restoring the building’s appeal and preserving its aesthetic value.'**
  String get insuranceAlertSubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageCode.
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageCode;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'Remaining:'**
  String get left;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @loginSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Seamless Access to Your Financial World'**
  String get loginSubTitle;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @maintanceOffers.
  ///
  /// In en, this message translates to:
  /// **'Free Maintenance Offer'**
  String get maintanceOffers;

  /// No description provided for @maintenanceServices.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Services'**
  String get maintenanceServices;

  /// No description provided for @manualReports.
  ///
  /// In en, this message translates to:
  /// **'Manual Reports'**
  String get manualReports;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @minimumLenght.
  ///
  /// In en, this message translates to:
  /// **'Your OTP must be 6 digits long'**
  String get minimumLenght;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @mobileNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get mobileNumberHint;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @nationalId.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get nationalId;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @noCalendarThisDay.
  ///
  /// In en, this message translates to:
  /// **'There are no appointments today'**
  String get noCalendarThisDay;

  /// No description provided for @noComplaints.
  ///
  /// In en, this message translates to:
  /// **'No complaints yet'**
  String get noComplaints;

  /// No description provided for @noEmployee.
  ///
  /// In en, this message translates to:
  /// **'No Employee'**
  String get noEmployee;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'You have no notifications yet'**
  String get noNotifications;

  /// No description provided for @noOrdersTillNow.
  ///
  /// In en, this message translates to:
  /// **'No orders yet'**
  String get noOrdersTillNow;

  /// No description provided for @noTasksTillNow.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get noTasksTillNow;

  /// No description provided for @notificationActivate.
  ///
  /// In en, this message translates to:
  /// **'Notifications activated successfully'**
  String get notificationActivate;

  /// No description provided for @notificationNotActivate.
  ///
  /// In en, this message translates to:
  /// **'Notifications not activated'**
  String get notificationNotActivate;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notSetYet.
  ///
  /// In en, this message translates to:
  /// **'not set yet'**
  String get notSetYet;

  /// No description provided for @noUndertakingsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No undertakings available'**
  String get noUndertakingsAvailable;

  /// No description provided for @noUnderTakingsTillNow.
  ///
  /// In en, this message translates to:
  /// **'No undertakings currently'**
  String get noUnderTakingsTillNow;

  /// No description provided for @numberCopied.
  ///
  /// In en, this message translates to:
  /// **'Phone number copied'**
  String get numberCopied;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offers;

  /// No description provided for @onboardingSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Experience hassle-free home and business maintenance with our expert team. We deliver professional services right when you need them.'**
  String get onboardingSubtitle1;

  /// No description provided for @onboardingSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Schedule maintenance services instantly through our user-friendly app. Choose from our wide range of professional services and get instant confirmations.'**
  String get onboardingSubtitle2;

  /// No description provided for @onboardingSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Rest assured with our certified professionals and satisfaction guarantee. We maintain the highest standards in every service we provide.'**
  String get onboardingSubtitle3;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Your Trusted Maintenance Partner in Saudi Arabia'**
  String get onboardingTitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Book Services with Just a Few Taps'**
  String get onboardingTitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Quality Service Guaranteed'**
  String get onboardingTitle3;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Service request date'**
  String get orderDate;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Fault details'**
  String get orderDetails;

  /// No description provided for @orderImages.
  ///
  /// In en, this message translates to:
  /// **'Fault images'**
  String get orderImages;

  /// No description provided for @orderName.
  ///
  /// In en, this message translates to:
  /// **'Fault name'**
  String get orderName;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @orderSendSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Request sent successfully'**
  String get orderSendSuccessfully;

  /// No description provided for @ordersNotStart.
  ///
  /// In en, this message translates to:
  /// **'Orders not yet started'**
  String get ordersNotStart;

  /// No description provided for @otherPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Other phone number'**
  String get otherPhoneNumber;

  /// No description provided for @otpIsIncorrect.
  ///
  /// In en, this message translates to:
  /// **'OTP is incorrect'**
  String get otpIsIncorrect;

  /// No description provided for @overdue.
  ///
  /// In en, this message translates to:
  /// **'(Overdue!)'**
  String get overdue;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordAtLeast;

  /// No description provided for @passwordDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordDoesNotMatch;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @passwordMustContainsLetter.
  ///
  /// In en, this message translates to:
  /// **'Password must contain a capital letter'**
  String get passwordMustContainsLetter;

  /// No description provided for @passwordRuleCapital.
  ///
  /// In en, this message translates to:
  /// **'There must be a capital letter'**
  String get passwordRuleCapital;

  /// No description provided for @passwordRuleLength.
  ///
  /// In en, this message translates to:
  /// **'There must be at least 8 characters'**
  String get passwordRuleLength;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @payment_due.
  ///
  /// In en, this message translates to:
  /// **'Your next payment is due in {days} days'**
  String payment_due(Object days);

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @paymentType.
  ///
  /// In en, this message translates to:
  /// **'Payment type'**
  String get paymentType;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @pendingList.
  ///
  /// In en, this message translates to:
  /// **'Waiting list'**
  String get pendingList;

  /// No description provided for @pendingOrders.
  ///
  /// In en, this message translates to:
  /// **'Pending Orders'**
  String get pendingOrders;

  /// No description provided for @personalData.
  ///
  /// In en, this message translates to:
  /// **'Personal Data'**
  String get personalData;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @pleaseEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get pleaseEnterPassword;

  /// No description provided for @pleaseSignFirst.
  ///
  /// In en, this message translates to:
  /// **'Please sign first'**
  String get pleaseSignFirst;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @rateNow.
  ///
  /// In en, this message translates to:
  /// **'Rate Now'**
  String get rateNow;

  /// No description provided for @rateService.
  ///
  /// In en, this message translates to:
  /// **'Rate the service'**
  String get rateService;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @rejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Rejection reason'**
  String get rejectionReason;

  /// No description provided for @rejectUndertaking.
  ///
  /// In en, this message translates to:
  /// **'Reject undertaking'**
  String get rejectUndertaking;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @replySent.
  ///
  /// In en, this message translates to:
  /// **'Reply sent successfully'**
  String get replySent;

  /// No description provided for @requestedTask.
  ///
  /// In en, this message translates to:
  /// **'Task requested'**
  String get requestedTask;

  /// No description provided for @requestService.
  ///
  /// In en, this message translates to:
  /// **'Request your service now'**
  String get requestService;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Your Password'**
  String get resetYourPassword;

  /// No description provided for @retypeNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-type New Password'**
  String get retypeNewPassword;

  /// No description provided for @retypePassword.
  ///
  /// In en, this message translates to:
  /// **'Please re-type your password'**
  String get retypePassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @saveNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Save New Password'**
  String get saveNewPassword;

  /// No description provided for @saveSignature.
  ///
  /// In en, this message translates to:
  /// **'Save signature'**
  String get saveSignature;

  /// No description provided for @selectAttachment.
  ///
  /// In en, this message translates to:
  /// **'Select Attachment'**
  String get selectAttachment;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'select Language'**
  String get selectLanguage;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Please select the service location'**
  String get selectLocation;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @serviceDetails.
  ///
  /// In en, this message translates to:
  /// **'Service Information'**
  String get serviceDetails;

  /// No description provided for @serviceRating.
  ///
  /// In en, this message translates to:
  /// **'Service Rating'**
  String get serviceRating;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @showDetails.
  ///
  /// In en, this message translates to:
  /// **'Show Details'**
  String get showDetails;

  /// No description provided for @signatureAdded.
  ///
  /// In en, this message translates to:
  /// **'Signature added'**
  String get signatureAdded;

  /// No description provided for @signatureAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Signature added successfully'**
  String get signatureAddedSuccessfully;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signUpAgreement.
  ///
  /// In en, this message translates to:
  /// **'By signing up you agree to our'**
  String get signUpAgreement;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @tapToSignHint.
  ///
  /// In en, this message translates to:
  /// **'Tap on the place where you want to sign'**
  String get tapToSignHint;

  /// No description provided for @task_arrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get task_arrived;

  /// No description provided for @task_arrived_alert.
  ///
  /// In en, this message translates to:
  /// **'Task: {title} is arrived now'**
  String task_arrived_alert(Object title);

  /// No description provided for @task_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get task_cancelled;

  /// No description provided for @task_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get task_completed;

  /// No description provided for @task_in_progress_alert.
  ///
  /// In en, this message translates to:
  /// **'Task: {title} is in progress now'**
  String task_in_progress_alert(Object title);

  /// No description provided for @task_inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get task_inProgress;

  /// No description provided for @task_late.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get task_late;

  /// No description provided for @task_on_the_way_alert.
  ///
  /// In en, this message translates to:
  /// **'Task: {title} is on the way now'**
  String task_on_the_way_alert(Object title);

  /// No description provided for @task_onHold.
  ///
  /// In en, this message translates to:
  /// **'On hold'**
  String get task_onHold;

  /// No description provided for @task_onTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get task_onTheWay;

  /// No description provided for @task_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get task_pending;

  /// No description provided for @task_pending_alert.
  ///
  /// In en, this message translates to:
  /// **'Task: {title} is pending now'**
  String task_pending_alert(Object title);

  /// No description provided for @task_waiting.
  ///
  /// In en, this message translates to:
  /// **'Not started yet'**
  String get task_waiting;

  /// No description provided for @task_waiting_alert.
  ///
  /// In en, this message translates to:
  /// **'Task: {title} is waiting now'**
  String task_waiting_alert(Object title);

  /// No description provided for @taskDetails.
  ///
  /// In en, this message translates to:
  /// **'Request Details'**
  String get taskDetails;

  /// No description provided for @taskRating.
  ///
  /// In en, this message translates to:
  /// **'Service Rating'**
  String get taskRating;

  /// No description provided for @tasksOutOfInsurance.
  ///
  /// In en, this message translates to:
  /// **'Service out of insurance'**
  String get tasksOutOfInsurance;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @thereIsNoPaymentsHistory.
  ///
  /// In en, this message translates to:
  /// **'There is no payments history'**
  String get thereIsNoPaymentsHistory;

  /// No description provided for @ticketNumber.
  ///
  /// In en, this message translates to:
  /// **'Ticket Number'**
  String get ticketNumber;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @totalNeedToPay.
  ///
  /// In en, this message translates to:
  /// **'Total amount due'**
  String get totalNeedToPay;

  /// No description provided for @toYourAccount.
  ///
  /// In en, this message translates to:
  /// **'to your account'**
  String get toYourAccount;

  /// No description provided for @trackEmployee.
  ///
  /// In en, this message translates to:
  /// **'Track Technician'**
  String get trackEmployee;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get trackOrder;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @undertakingAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get undertakingAccepted;

  /// No description provided for @undertakingCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get undertakingCompleted;

  /// No description provided for @undertakingPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get undertakingPending;

  /// No description provided for @undertakingRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get undertakingRejected;

  /// No description provided for @underTakings.
  ///
  /// In en, this message translates to:
  /// **'Undertakings'**
  String get underTakings;

  /// No description provided for @unlessOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one image'**
  String get unlessOneImage;

  /// No description provided for @unlessOneInterval.
  ///
  /// In en, this message translates to:
  /// **'Please select one time interval'**
  String get unlessOneInterval;

  /// No description provided for @updateAccount.
  ///
  /// In en, this message translates to:
  /// **'Update Your Account'**
  String get updateAccount;

  /// No description provided for @updatePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Update Personal Information'**
  String get updatePersonalInfo;

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @validatorEmptyField.
  ///
  /// In en, this message translates to:
  /// **'This field cannot be empty.'**
  String get validatorEmptyField;

  /// No description provided for @validatorEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email.'**
  String get validatorEnterEmail;

  /// No description provided for @validatorEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get validatorEnterPassword;

  /// No description provided for @validatorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address.'**
  String get validatorInvalidEmail;

  /// No description provided for @validatorInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number.'**
  String get validatorInvalidNumber;

  /// No description provided for @validatorInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number.'**
  String get validatorInvalidPhone;

  /// No description provided for @validatorPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long.'**
  String get validatorPasswordTooShort;

  /// No description provided for @verficationDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code sent to your WhatsApp number registered in the contract.'**
  String get verficationDescription;

  /// No description provided for @verificationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Verification successful!'**
  String get verificationSuccess;

  /// No description provided for @verificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Verification Code'**
  String get verificationTitle;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @viewUndertaking.
  ///
  /// In en, this message translates to:
  /// **'View undertaking'**
  String get viewUndertaking;

  /// No description provided for @visitationCancel.
  ///
  /// In en, this message translates to:
  /// **'Visit has been cancelled'**
  String get visitationCancel;

  /// No description provided for @visited.
  ///
  /// In en, this message translates to:
  /// **'Visit completed'**
  String get visited;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @writeRejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Write rejection reason...'**
  String get writeRejectionReason;

  /// No description provided for @youAreOutOfInsurance.
  ///
  /// In en, this message translates to:
  /// **'You are out of insurance'**
  String get youAreOutOfInsurance;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your Account'**
  String get yourAccount;

  /// No description provided for @yourPassword.
  ///
  /// In en, this message translates to:
  /// **'Your Password'**
  String get yourPassword;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
