import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:hulul/features/auth/presentation/pages/login_screen.dart';
import 'package:hulul/features/auth/presentation/pages/onboarding.dart';
import 'package:hulul/features/main/presentation/bloc/main/main_cubit.dart';
import 'package:hulul/features/main/presentation/pages/main_page.dart'; // Update with your real home screen

class AppLauncher extends StatefulWidget {
  const AppLauncher({super.key});

  @override
  State<AppLauncher> createState() => _AppLauncherState();
}

class _AppLauncherState extends State<AppLauncher> {
  Widget? targetScreen ;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final generalCubit = context.read<GeneralCubit>();

    final isFirst = await generalCubit.isFirstInstall();
    if (isFirst) {
      setState(() {
        targetScreen = const Onboarding();
      });
      return;
    }

    final token = await generalCubit.getLoginToken();
    if (token == null || token.isEmpty) {
      setState(() {
        targetScreen = BlocProvider(
          create: (_) => getIt<LoginCubit>(),
          child: const LoginScreen(),
        );
      });
    } else {
      setState(() {
        targetScreen = const MainPage(); // Or your main app screen
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return targetScreen ??
        const Scaffold(backgroundColor: AppColors.white, body: Center(child: CircularProgressIndicator()));
  }
}
