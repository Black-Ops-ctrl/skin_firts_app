import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/authentication/custom_authentication_text_fields.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

//-------------------------------------------------------------------------------------------------

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child: SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          centerTitle: true,
          foregroundColor: AppTheme.txtHeading,
          title: Text(AppStrings.signup, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {Get.back();},
          ),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),
              Text(AppStrings.fullName, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 1.5.h),
              CustomTextField(
                hintText: 'Enter your full name',
                prefixIcon: Icons.person_rounded,
              ),
              SizedBox(height: 1.5.h),
              Text(AppStrings.email, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 1.5.h),
              CustomTextField(
                hintText: 'Enter your email',
                prefixIcon: Icons.email_rounded,
              ),
              SizedBox(height: 1.5.h),
              Text(AppStrings.password, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 1.5.h),
              CustomTextField(
                hintText: 'Enter your password',
                prefixIcon: Icons.lock_rounded,
                obscureText: true,
              ),
              SizedBox(height: 1.5.h),
              Text (AppStrings.mobileNumber, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
              SizedBox(height: 1.5.h),
              CustomTextField(
                hintText: 'Enter your mobile number',
                prefixIcon: Icons.phone_android,
              ),
              SizedBox(height: 2.h),
              Align(
                alignment: Alignment.center,
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('By Continuing, you agree to ', style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor,),),
                    TextButton(
                      onPressed: () {Get.toNamed('/privacy');},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(AppStrings.privacyPolicy, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),),
                    ),
                    Text('.',style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor),),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 20.w),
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
                    child: Text(AppStrings.signup, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),),
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Align(
                alignment: Alignment.center,
                child: Text(AppStrings.orSignupWith, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor,),),
              ),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.red.shade50,
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.g_mobiledata_rounded, size: 30, color: AppTheme.redColor,),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.blue.shade50,
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.facebook, size: 30, color: AppTheme.blueColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.green.shade50,
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.fingerprint, size: 30, color: AppTheme.greenColor,),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppStrings.alreadyHaveAnAccount, style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor),),
                  TextButton(
                    onPressed: () {Get.toNamed('/login');},
                    child: Text(AppStrings.login, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
