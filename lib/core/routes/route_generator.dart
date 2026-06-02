import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/utils/slide_page_route.dart';
import 'package:hulul/features/auth/presentation/cubit/active_account/active_account_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/create_password/create_password_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/reset_password/reset_password_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/verify/verify_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/verify/verify_state.dart';
import 'package:hulul/features/auth/presentation/pages/active_account_screen.dart';
import 'package:hulul/features/auth/presentation/pages/create_password_screen.dart';
import 'package:hulul/features/auth/presentation/pages/edit_profile_screen.dart';
import 'package:hulul/features/auth/presentation/pages/login_screen.dart';
import 'package:hulul/features/auth/presentation/pages/onboarding.dart';
import 'package:hulul/features/auth/presentation/pages/reset_password_screen.dart';
import 'package:hulul/features/auth/presentation/pages/success_verify_screen.dart';
import 'package:hulul/features/auth/presentation/pages/verify_screen.dart';
import 'package:hulul/features/notifications/presentation/pages/notifications_screen.dart';
import 'package:hulul/features/calender/presentation/cubit/tracking/tracking_cubit.dart';
import 'package:hulul/features/calender/presentation/screens/track_task_screen.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:hulul/core/widgets/pdf_viewer_screen.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/main/main_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/pages/main_page.dart';
import 'package:hulul/features/main/presentation/pages/request_service_screen.dart';
import 'package:hulul/features/main/presentation/pages/service_details_screen.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/screens/order_details_screen.dart';
import 'package:hulul/features/settings/presentation/cubit/change_password/change_password_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/peronal_info/personal_info_cubit.dart';
import 'package:hulul/features/settings/presentation/pages/change_password_screen.dart';
import 'package:hulul/features/settings/presentation/pages/contracts_screen.dart';
import 'package:hulul/features/settings/presentation/pages/edit_personal_info_screen.dart';
import 'package:hulul/features/settings/presentation/pages/out_of_insurance_screen.dart';
import 'package:hulul/features/settings/presentation/pages/payments_screen.dart';
import 'package:hulul/features/settings/presentation/pages/personal_info_screen.dart';
import 'package:hulul/features/settings/presentation/pages/payment_webview_screen.dart';
import 'package:hulul/features/settings/presentation/pages/settings_screen.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaints_cubit.dart';
import 'package:hulul/features/complaints/presentation/cubit/create_complaint_cubit.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaint_details_cubit.dart';
import 'package:hulul/features/complaints/presentation/screens/complaints_list_screen.dart';
import 'package:hulul/features/complaints/presentation/screens/create_complaint_screen.dart';
import 'package:hulul/features/complaints/presentation/screens/complaint_details_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Getting arguments passed in while calling Navigator.pushNamed
    final args = settings.arguments;

    switch (settings.name) {
      case AppRoutes.initial:
        return MaterialPageRoute(
          builder:
              (_) =>
                  const Scaffold(body: Center(child: Text('Initial Screen'))),
        );
      case AppRoutes.activeAccount:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => getIt<ActiveAccountCubit>(),
            child: const ActiveAccountScreen(),
          ),
        );
      case AppRoutes.resetPassword:
        return SlidePageRoute(
          page: BlocProvider(
            create: (_) => getIt<ResetPasswordCubit>(),
            child: const ResetPasswordScreen(),
          ),
        );
      case AppRoutes.verify:
        final args = settings.arguments as Map<String, dynamic>;
        final isFromLogin = args['isFromLogin'] == true;

        return SlidePageRoute(
          page: BlocProvider(
            create: (context) {
              final cubit = getIt<VerifyCubit>();
              if (isFromLogin) {
                cubit.initFromLogin(
                  nationalId: args['nationalId'],
                  isFromLogin: args['isFromLogin'],
                  rememberMe: args['rememberMe'] ?? false,
                );
              } else {
                cubit.init(args['nationalId'], args['isFromActive']);
              }
              return cubit;
            },
            child: const VerifyScreen(),
          ),
        );
      case AppRoutes.createPassword:
        final args = settings.arguments as Map<String, dynamic>;

        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<CreatePasswordCubit>()..initNationalId(
                      args["nationalId"],
                      args["isFromActive"],
                    ),
            child: const CreatePasswordScreen(),
          ),
        );
      case AppRoutes.changePassword:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<ChangePasswordCubit>(),
            child: const ChangePasswordScreen(),
          ),
        );
      case AppRoutes.successVerify:
        return SlidePageRoute(
          page: BlocProvider.value(
            value: settings.arguments as VerifyCubit,
            child: SuccessVerifyScreen(),
          ),
        );
      case AppRoutes.editProfile:
        final args = settings.arguments as Map<String, dynamic>;

        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<EditProfileCubit>()..login(
                      args["nationalId"],
                      args["password"],
                      context.read<GeneralCubit>().currentLocale.languageCode,
                    ),
            child: const EditProfileScreen(),
          ),
        );

      case AppRoutes.login:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case AppRoutes.onboarding:
        return SlidePageRoute(page: const Onboarding());
      case AppRoutes.main:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<MainCubit>(),
            child: const MainPage(),
          ),
        );
      case AppRoutes.requestServices:
        final args = settings.arguments as Map<String, dynamic>;

        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<RequestServiceCubit>()
                      ..updateServiceSelected(args["service"] as ServiceModel)
                      ..generateTimeIntervals(args["start"], args["end"])
                      ..initialServices(args["services"] as List<ServiceModel>),
            child: RequestServiceScreen(),
          ),
        );
      case AppRoutes.servicesDetails:
        final service = settings.arguments as ServiceModel;
        return SlidePageRoute(page: ServiceDetailsScreen(service: service));
      case AppRoutes.orderDetails:
        if (settings.arguments is TaskItem) {
          return SlidePageRoute(
            page: OrderDetailsScreen(taskItem: settings.arguments as TaskItem),
          );
        }
        final args = settings.arguments as Map<String, dynamic>;
        return SlidePageRoute(
          page: OrderDetailsScreen(
            taskItem: args["data"] as TaskItem,
            isFinish: true,
          ),
        );
      case AppRoutes.contracts:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) {
              final generalCubit = context.read<GeneralCubit>();
              return getIt<ContractsCubit>()..getUnderTakings(
                generalCubit.state.token!,
                generalCubit.currentLocale.languageCode,
              );
            },
            child: ContractsScreen(),
          ),
        );
      case AppRoutes.payments:
        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<PaymentsCubit>()..getPayments(
                      context.read<GeneralCubit>().state.token!,
                      context.read<GeneralCubit>().currentLocale.languageCode,
                    ),
            child: PaymentsScreen(),
          ),
        );
      case AppRoutes.personalInfo:
        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<PersonalInfoCubit>()
                      ..initializeDefaultBuilding(
                        context.read<GeneralCubit>().state.user?.buildings ??
                            [],
                      )
                      ..initializeUserData(
                        context.read<GeneralCubit>().state.user!,
                      ),
            child: PersonalInfoScreen(),
          ),
        );
      case AppRoutes.editPersonalInfo:
        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<PersonalInfoCubit>()
                      ..initializeDefaultBuilding(
                        context.read<GeneralCubit>().state.user?.buildings ??
                            [],
                      )
                      ..initializeUserData(
                        context.read<GeneralCubit>().state.user!,
                      ),
            child: EditPersonalInfoScreen(),
          ),
        );
      case AppRoutes.outOfInsurance:
        return SlidePageRoute(page: OutOfInsuranceScreen());
      case AppRoutes.trackTask:
        return SlidePageRoute(
          page: BlocProvider(
            create:
                (context) =>
                    getIt<TrackingCubit>()..getTrackingTask(
                      context.read<GeneralCubit>().state.token!,
                      context.read<GeneralCubit>().currentLocale.languageCode,
                      (settings.arguments as TaskItem).id,
                    ),
            child: TrackTaskScreen(task: settings.arguments as TaskItem),
          ),
        );
      case AppRoutes.notifications:
        return SlidePageRoute(page: const NotificationsScreen());
      case AppRoutes.paymentWebView:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) {
              final generalCubit = context.read<GeneralCubit>();
              return getIt<PaymentsCubit>()..payInvoice(
                settings.arguments as int,
                generalCubit.state.token!,
                generalCubit.currentLocale.languageCode,
              );
            },
            child: PaymentWebViewScreen(paymentId: settings.arguments as int),
          ),
        );
      case AppRoutes.settings:
        return SlidePageRoute(page: const SettingsScreen());
      case AppRoutes.complaintsList:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) {
              final generalCubit = context.read<GeneralCubit>();
              return getIt<ComplaintsCubit>()..fetchComplaints(
                token: generalCubit.state.token!,
                langCode: generalCubit.currentLocale.languageCode,
              );
            },
            child: const ComplaintsListScreen(),
          ),
        );
      case AppRoutes.createComplaint:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) => getIt<CreateComplaintCubit>(),
            child: const CreateComplaintScreen(),
          ),
        );
      case AppRoutes.complaintDetails:
        return SlidePageRoute(
          page: BlocProvider(
            create: (context) {
              final generalCubit = context.read<GeneralCubit>();
              return getIt<ComplaintDetailsCubit>()..fetchComplaintDetails(
                id: settings.arguments as int,
                token: generalCubit.state.token!,
                langCode: generalCubit.currentLocale.languageCode,
              );
            },
            child: ComplaintDetailsScreen(
              complaintId: settings.arguments as int,
            ),
          ),
        );
      case AppRoutes.pdfViewer:
        final args = settings.arguments as Map<String, dynamic>;
        return SlidePageRoute(
          page: PDFViewerScreen(
            url: args['url'] as String,
            title: args['title'] as String,
          ),
        );

      default:
        // If there is no such named route in the switch statement
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(child: Text('Route ${settings.name} not found')),
              ),
        );
    }
  }
}
