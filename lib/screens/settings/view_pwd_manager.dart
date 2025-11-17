import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_strings.dart';
import 'package:skin_firts_app/widgets/authentication/custom_authentication_text_fields.dart';
import '../../../core/app_theme.dart';

class ViewPwdManager extends StatefulWidget {
  const ViewPwdManager({super.key});
  @override
  State<ViewPwdManager> createState() => _ViewPwdManagerState();
}
class _ViewPwdManagerState extends State<ViewPwdManager> {
  @override

  //-------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child:SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: AppTheme.txtHeading,
          centerTitle: true,
          title: Text(AppStrings.passwordManager, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.symmetric(vertical: 5.sp)),
              Text(AppStrings.currentPassword, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 2.h),
              CustomTextField(hintText: 'Enter your current password', prefixIcon: Icons.lock, obscureText: true,),
              SizedBox(height: 1.5.h),
              Text(AppStrings.newPassword, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 2.h),
              CustomTextField(hintText: 'Enter your new password', prefixIcon: Icons.lock, obscureText: true,),
              SizedBox(height: 1.5.h),
              Text(AppStrings.confirmNewPassword, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 2.h),
              CustomTextField(hintText: 'Re-enter your new password', prefixIcon: Icons.lock, obscureText: true,),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.h),
                child: SizedBox(
                  width: double.infinity,
                  height: 6.h,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.snackbar(
                        "Password Changed Successfully",
                        "Your password has been updated.",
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
                    child: Text(AppStrings.confirm, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor,),
                    ),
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
