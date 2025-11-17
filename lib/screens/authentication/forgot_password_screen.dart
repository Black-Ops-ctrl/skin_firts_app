import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/authentication/custom_authentication_text_fields.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordState();
}

//-------------------------------------------------------------------------------------------------

class _ForgotPasswordState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child: SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: AppTheme.txtHeading,
          centerTitle: true,
          title: Text(AppStrings.forgotPassword, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Get.back();
            },
          ),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),
              Text(AppStrings.oldPassword, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
              SizedBox(height: 1.5.h),
              const CustomTextField(
                hintText: 'Enter your old password',
                prefixIcon: Icons.lock_rounded,
                obscureText: true,
              ),
              SizedBox(height: 1.5.h),
              Text(AppStrings.newPassword, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
              SizedBox(height: 1.5.h),
              const CustomTextField(
                hintText: 'Enter your new password',
                prefixIcon: Icons.lock_rounded,
                obscureText: true,
              ),
              SizedBox(height: 4.h),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 24.w),
                child: SizedBox(
                  width: double.infinity,
                  height: 6.h,
                  child: ElevatedButton(
                    onPressed: () {Get.toNamed('/login');},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.txtHeading,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(AppStrings.confirm, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
