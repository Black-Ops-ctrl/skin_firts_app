import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../core/app_styles.dart';
import '../../../core/app_theme.dart';
import '../../core/app_strings.dart';

class ViewPrivacy extends StatelessWidget {
  const ViewPrivacy({super.key});
  @override

  //---------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child:SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: AppTheme.txtHeading,
          centerTitle: true,
          title: Text(AppStrings.privacyPolicy,
            style: AppTextStyles.medium2.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 1.h),
                Text(AppStrings.privacyPolicyParagraph1, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, height: 1.5,), textAlign: TextAlign.justify,),
                SizedBox(height: 2.h),
                Text(AppStrings.termsConditions, style: AppTextStyles.medium2.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
                SizedBox(height: 1.5.h),
                Text(AppStrings.termsConditionPoint1, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, height: 1.5,), textAlign: TextAlign.justify,),
                SizedBox(height: 1.h),
                Text(AppStrings.termsConditionPoint2, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, height: 1.5,), textAlign: TextAlign.justify,),
                SizedBox(height: 1.h),
                Text(AppStrings.termsConditionPoint3, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, height: 1.5,), textAlign: TextAlign.justify,),
                SizedBox(height: 1.h),
                Text(AppStrings.termsConditionPoint4, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, height: 1.5,), textAlign: TextAlign.justify,),
                SizedBox(height: 1.h),
                Text(AppStrings.termsConditionPoint5, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, height: 1.5,), textAlign: TextAlign.justify,),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}
