import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/calender/presentation/cubit/calender_cubit.dart';
import 'package:hulul/features/calender/presentation/screens/calender_screen.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/pages/home_screen.dart';
import 'package:hulul/features/main/presentation/pages/offer_screen.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_cubit.dart';
import 'package:hulul/features/orders/presentation/screens/orders_screen.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_cubit.dart';
import 'package:hulul/features/settings/presentation/pages/payments_screen.dart';
import 'package:lottie/lottie.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getUser();
  }

  Future<void> getUser() async {
    final generalCubit = context.read<GeneralCubit>();
    final token = await generalCubit.getLoginToken();
    if (token != null) {
      await generalCubit.saveLoginToken(token);
      // await generalCubit.getTasks(token,generalCubit.currentLocale.languageCode);
      await generalCubit.getUser(
        token,
        generalCubit.currentLocale.languageCode,
      );
    }
    if (!mounted) return;

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
      final diff = (_pageController.page ?? 0).round() - index;
      if (diff.abs() == 1) {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        _pageController.jumpToPage(index);
      }
    });
  }

  List<Widget> buildScreens(String token, String langCode) {
    return [
      BlocProvider(
        create: (context) => getIt<HomeCubit>()..getHomeData(token, langCode),
        child: const HomeScreen(),
      ),
      BlocProvider(
        create: (context) => getIt<CalenderCubit>(),
        child: CalenderScreen(),
      ),
      OfferScreen(),

      BlocProvider(
        create: (context) => getIt<OrdersCubit>(),
        child: const OrdersScreen(),
      ),
      BlocProvider(
        create:
            (context) => getIt<PaymentsCubit>()..getPayments(token, langCode),
        child: const PaymentsScreen(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final generalCubit = context.watch<GeneralCubit>();
    final langCode = generalCubit.currentLocale.languageCode;
    final token = generalCubit.state.token;

    return BlocListener<GeneralCubit, GeneralState>(
      listener: (context, state) {
        if (state.isSuccess) {
          generalCubit.checkContractAlerts();
          generalCubit.initVisibleAlerts();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,

        body:
            (isLoading || token == null)
                ? Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryOrange,
                  ),
                )
                : PageView(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  children: buildScreens(token, langCode),
                ),
        bottomNavigationBar: BottomAppBar(
          surfaceTintColor: AppColors.transparent,
          height: 75.h,
          color: AppColors.white,
          elevation: 8,
          child: SizedBox(
            height: 70.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildNavItem(0, AppIcons.home, AppStrings.instance.home),
                _buildNavItem(
                  1,
                  AppIcons.calender,
                  AppStrings.instance.calendar,
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _onItemTapped(2),
                    child: Container(
                      color: AppColors.transparent,
                      child: Center(
                        child: Container(
                          height: 60.w,
                          width: 60.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryOrange,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gradientOrangeDark.withAlpha(
                                  50,
                                ),
                                spreadRadius: 0,
                                blurRadius: 19,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ColorFiltered(
                            colorFilter: const ColorFilter.mode(
                              AppColors.white,
                              BlendMode.srcIn,
                            ),
                            child: Lottie.asset(
                              'assets/animations/gift.json',
                              height: 120.h,
                              width: 120.w,
                              fit: BoxFit.contain,
                              repeat: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                _buildNavItem(3, AppIcons.orders, AppStrings.instance.orders),
                _buildNavItem(
                  4,
                  AppIcons.wallet,
                  AppStrings.instance.payments,
                ), // Updated fifth tab to Payments
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onItemTapped(index),
        child: Container(
          color: AppColors.transparent,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    iconPath,
                    width: isSelected ? 28.w : 24.w,
                    height: isSelected ? 28.h : 24.h,
                    colorFilter: ColorFilter.mode(
                      isSelected ? AppColors.orange : AppColors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    label,
                    style: AppTextStyles.fontCairo12TextGreyRegular.copyWith(
                      color: isSelected ? AppColors.gradientOrangeDark : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
