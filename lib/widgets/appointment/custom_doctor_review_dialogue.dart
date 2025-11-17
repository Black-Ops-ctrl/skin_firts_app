import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../core/app_theme.dart';
import '../../../core/app_styles.dart';

class DoctorReviewDialog extends StatelessWidget {
  final String imagePath;
  final String name;
  final String designation;
  final String experience;
  final String profile;

  const DoctorReviewDialog({
    super.key,
    required this.imagePath,
    required this.name,
    required this.designation,
    required this.experience,
    required this.profile,
  });

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(6.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 40, backgroundImage: AssetImage(imagePath)),
            SizedBox(height: 1.5.h),
            Text(name, style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold,),),
            Text(designation, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor,),),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(color: AppTheme.redColor, borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lightbulb_outline, color: AppTheme.yellowColor, size: 20.sp),
                      SizedBox(width: 2.w),
                      Text('$experience years experience', style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold,),),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Text(profile, textAlign: TextAlign.center,style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.h),
            TextButton(
              onPressed: () => Get.back(),
              child: Text('Close', style: AppTextStyles.medium1.copyWith(color: AppTheme.redColor, fontWeight: FontWeight.bold,),),),
          ],
        ),
      ),
    );
  }
}
