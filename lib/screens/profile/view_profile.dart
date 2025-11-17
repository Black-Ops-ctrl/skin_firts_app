import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/profile/custom_view_profile_text_fields.dart';

class ViewProfile extends StatefulWidget {
  const ViewProfile({super.key});

  @override
  State<ViewProfile> createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {
  @override

  //------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child:SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          foregroundColor: AppTheme.backgroundColor,
          backgroundColor: AppTheme.primaryColor,
          title: Text(AppStrings.viewProfile,style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold, color: AppTheme.txtHeading),),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 2.h),
            Center(
              child: CircleAvatar(
                radius: 35.sp,
                backgroundColor: AppTheme.lightBlueColor,
                backgroundImage: const AssetImage('assets/images/profile.png'),
              ),
            ),
            SizedBox(height: 2.h),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  Text(AppStrings.fullName, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
                  SizedBox(height: 1.5.h),
                  CustomProfileTextField(value: 'John Doe', icon: Icons.person),
                  SizedBox(height: 2.h),
                  Text(AppStrings.emailAddress, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading,fontWeight: FontWeight.bold),),
                  SizedBox(height: 1.5.h),
                  CustomProfileTextField(value: 'john123@gmail.com', icon: Icons.email_rounded),
                  SizedBox(height: 2.h),
                  Text(AppStrings.mobileNumber, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading,fontWeight: FontWeight.bold),),
                  SizedBox(height: 1.5.h),
                  CustomProfileTextField(value: '+92-304-46646818', icon: Icons.phone_android),
                  Padding(
                    padding:EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.h),
                    child: SizedBox(
                      width: double.infinity,
                      height: 6.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.snackbar(
                            "Update Successfully",
                            "Your profile has been updated.",
                            snackPosition: SnackPosition.TOP,
                            backgroundColor: AppTheme.backgroundColor,
                            colorText: AppTheme.primaryColor,
                            borderRadius: 14.0,
                            margin: const EdgeInsets.all(12.0),
                            duration: const Duration(seconds: 3),
                            animationDuration: const Duration(milliseconds: 300),
                            borderWidth: 2.0,
                            borderColor: AppTheme.primaryColor,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.txtHeading,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(AppStrings.update,style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
