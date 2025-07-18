// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hulul/core/constants/app_images.dart';
// import 'package:hulul/core/constants/app_strings.dart';
// import 'package:hulul/core/theme/app_colors.dart';
// import 'package:hulul/features/main/presentation/widgets/star_rating.dart';

// class FeaturedServiceItem extends StatelessWidget {
//   final String title;
//   final String price;
//   final int? rating;
//   final Function(int) onRate;

//   const FeaturedServiceItem({
//     super.key,
//     required this.title,
//     required this.price,
//     required this.rating,
//     required this.onRate,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         margin: EdgeInsets.only(bottom: 16.h),
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//         decoration: BoxDecoration(
//           color: AppColors.navBackground,
//           borderRadius: BorderRadius.circular(12.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 10,
//               offset: Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 80.w,
//               height: 80.w,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8.r),
//                 image: DecorationImage(
//                   image: AssetImage(AppImages.serviceImage),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(width: 16.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Text(
//                     price,
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       color: AppColors.deepGrey,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   rating == null
//                       ? TextButton(
//                           style: TextButton.styleFrom(
//                             padding: EdgeInsets.zero,
//                             foregroundColor: AppColors.orange,
//                           ),
//                           onPressed: () async {
//                             final selectedRating = await _showRatingBottomSheet(context);
//                             if (selectedRating != null) {
//                               onRate(selectedRating);
//                             }
//                           },
//                           child: Text(AppStrings.instance.rateService),
//                         )
//                       : Row(
//                           children: [
//                             Icon(Icons.star, color: Colors.amber, size: 16.sp),
//                             SizedBox(width: 4.w),
//                             Text(
//                               '($rating)',
//                               style: TextStyle(
//                                 fontSize: 12.sp,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ],
//                         ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<int?> _showRatingBottomSheet(BuildContext context) async {
//     int? rate;
//     await showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//       ),
//       builder: (_) => Container(
//         padding: EdgeInsets.all(16.w),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               AppStrings.instance.serviceRating,
//               style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 20.h),
//             StarRating(
//               taskItem: t,
//               onRatingSelected: (r) => rate = r,
//             ),
//             SizedBox(height: 20.h),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.orange,
//                 minimumSize: Size(double.infinity, 45.h),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//               ),
//               child: Text(
//                 AppStrings.instance.confirm,
//                 style: TextStyle(color: Colors.white, fontSize: 16.sp),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//     return rate;
//   }
// }
