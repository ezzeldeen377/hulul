import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/features/main/presentation/pages/home_screen.dart';
import 'package:lottie/lottie.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    HomeScreen(),
    const Center(child: Text('Appointments')),
    const Center(child: Text('Profile')),
    const Center(child: Text('Settings')),
  ];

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
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _screens,
      ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
extendBody: true,
      floatingActionButton: Container(
        height: 60.w,
        width: 60.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.deepOrange, // customize
        ),
        child:
        ColorFiltered(
  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),child:  Lottie.asset(
                    'assets/animations/gift.json',
                    height: 120.h,
                    width: 120.w,
                    fit: BoxFit.contain,
                    repeat: true,
                  ), // your FAB icon
        )
      ),
      bottomNavigationBar: BottomAppBar(
        surfaceTintColor: AppColors.transparent,height: 75.h,
        shape: const CircularNotchedRectangle(),
        notchMargin: 12.r,
        color: AppColors.navBackground,
        elevation: 8,
        child: SizedBox(
          height: 70.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(0, AppIcons.home, 'الرئيسية'),
              _buildNavItem(1, AppIcons.calender, 'المواعيد'),
              SizedBox(width: 60.w), // space for FAB
              _buildNavItem(2, AppIcons.orders, 'الطلبات'),
              _buildNavItem(3,AppIcons.settings, 'الإعدادات'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconPath,
            width: isSelected ? 28.w : 24.w,
            height: isSelected ? 28.h : 24.h,
            colorFilter: ColorFilter.mode(
              isSelected ? Colors.red : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.red : Colors.grey,
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }
}
