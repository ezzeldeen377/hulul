import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class ServiceDetailsScreen extends StatelessWidget {
  const ServiceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title:  Text(AppStrings.instance.serviceDetails,style: AppTextStyles.fontCairo22BlackMedium,),
        centerTitle: true,
         leading: GestureDetector(
          onTap: () {
            context.pop();
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightGrey2,
            ),
            margin: EdgeInsets.all(5.r),
            child: Icon(Icons.arrow_back_ios_new, size: 20.r),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sectionTitle("عنوان الخدمة:"),
              sectionText("غسيل عمائر وواجهات خارجية"),
              space(),
    
              sectionTitle("نبذة عن الخدمة:"),
              sectionText(
                "نقدم لك خدمة غسيل المباني والشركات باستخدام أحدث المعدات والمنظفات الآمنة لضمان نظافة الواجهات الخارجية وإزالة الأتربة والأوساخ المتراكمة، مما يعيد للمبنى مظهره الجذاب ويحافظ على قيمته الجمالية.",
              ),
              space(),
    
              sectionTitle("ميزات الخدمة:"),
              bulletList([
                "فريق متخصص ومدرب بأعلى معايير السلامة.",
                "استخدام تقنيات حديثة للوصول للأدوار المرتفعة بأمان.",
                "مواد تنظيف صديقة للبيئة وآمنة على السطح.",
                "سرعة في التنفيذ مع الحفاظ على الجودة.",
              ]),
              space(),
    
              sectionTitle("المناسبات والاستخدامات:"),
              sectionText(
                "خدمة مناسبة للمباني الإدارية، الأبراج السكنية، الواجهات الزجاجية، والشركات التي تقوم بالحفاظ على واجهة نظيفة وجذابة.",
              ),
              space(),
    
              sectionTitle("كيف تحجز الخدمة؟"),
              sectionText(
                "اختر التاريخ والوقت المناسب لك عبر التطبيق، وسيصل فريقنا إليك في الموعد المحدد!",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style:AppTextStyles.fontCairo16BlackBold
    );
  }

  Widget sectionText(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Text(
        text,
        style:AppTextStyles.fontCairo14BlackRegular
      ),
    );
  }

  Widget bulletList(List<String> items) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map((item) => Padding(
                  padding: EdgeInsets.only(bottom: 6.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("• "),
                      Expanded(
                        child: Text(
                          item,
        style:AppTextStyles.fontCairo14BlackRegular
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget space() => SizedBox(height: 20.h);
}
