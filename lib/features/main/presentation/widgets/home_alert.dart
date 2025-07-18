import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/common/models/home_alert_model.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class HomeAlert extends StatefulWidget {
  const HomeAlert({
    super.key,
    required this.isVisible,
    required this.onClose, required this.alert,

  });

  final bool isVisible;
  final VoidCallback onClose;
  final HomeAlertModel alert ;

  @override
  State<HomeAlert> createState() => _HomeAlertState();
}

class _HomeAlertState extends State<HomeAlert> {
  @override
  Widget build(BuildContext context) {
    if (!widget.isVisible) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w,),
      decoration: BoxDecoration(
        color:widget.alert.color,
      ),
      child: Row(
        children: [
          SvgPicture.asset(widget.alert.iconPath),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
             widget.alert.title,
              style: AppTextStyles.fontCairo16WhiteRegular,
            ),
          ),
          IconButton(
            onPressed: widget.onClose,
            icon: Icon(Icons.close, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}
