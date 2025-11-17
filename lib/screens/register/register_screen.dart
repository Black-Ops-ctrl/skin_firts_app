import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';
import 'package:skin_firts_app/core/app_strings.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  //--------------------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo1.png',
                    width: 40.w,
                    height: 40.w,
                  ),
                  SizedBox(height: 2.h),
                  Text(AppStrings.appName, textAlign: TextAlign.center, style: AppTextStyles.large1.copyWith(color: AppTheme.txtHeading,),),
                  SizedBox(height: 1.h),
                  Text(AppStrings.dermatologyCenter, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading,),),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 3.h),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 6.h,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.toNamed('/login');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.txtHeading,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(AppStrings.login, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor,),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  SizedBox(
                    width: double.infinity,
                    height: 6.h,
                    child: ElevatedButton(
                      onPressed: () {Get.toNamed('/signup');},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                          side: BorderSide(color: AppTheme.txtHeading),
                        ),
                      ),
                      child: Text(AppStrings.signup, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading,),),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
