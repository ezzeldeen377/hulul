import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/app_launcher.dart';
import 'package:hulul/core/config/app_bloc_observer.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/l10n/app_localizations.dart';
import 'package:hulul/custom_sphlash.dart';
import 'package:hulul/firebase_options.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:overlay_support/overlay_support.dart';
import 'core/routes/route_generator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/routes/app_routes.dart';
import 'core/helper/navigator.dart';
import 'core/helper/notification_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationHelper.init(); // Initialize Notification Support
  await initializeDateFormatting();

  await ScreenUtil.ensureScreenSize();
  configureDependencies();
  Bloc.observer = AppBlocObserver(); // Register BlocObserver

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<GeneralCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt<NotificationsCubit>(),
        ),
      ],
      child: OverlaySupport.global(child: const MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final designSize =
        width >= 600
            ? const Size(768, 1024) // Tablet/iPad design size
            : const Size(390, 963);
    return ScreenUtilInit(
      designSize: designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<GeneralCubit, GeneralState>(
          builder: (context, state) {
            return MaterialApp(
              title: 'Hulul',
              debugShowCheckedModeBanner: false,
              navigatorKey: appNavigatorKey, // Add Global Navigator Key
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: context.read<GeneralCubit>().currentLocale,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: AppColors.primaryOrange,
                ),
                useMaterial3: true,
              ),
              builder: (context, child) {
                AppStrings.init(context);
                return child!;
              },
              home: AppLauncher(),
              onGenerateRoute: RouteGenerator.generateRoute,
            );
          },
        );
      },
    );
  }
}
