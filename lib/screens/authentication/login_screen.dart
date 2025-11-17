import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/authentication/custom_authentication_text_fields.dart';
import '../register/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override

  //-------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return WillPopScope(onWillPop: () async {Get.back();return false;},
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppTheme.primaryColor,
            centerTitle: true,
            foregroundColor: AppTheme.txtHeading,
            title: Text(AppStrings.login, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
            leading: IconButton(icon: Icon(Icons.arrow_back), onPressed: () {Get.off(() => RegisterScreen());},),
          ),
          backgroundColor: AppTheme.primaryColor,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),
                Text(AppStrings.welcome, style: AppTextStyles.large.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
                SizedBox(height: 2.h),
                Text(AppStrings.loginParagraph, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor),
                ),
                SizedBox(height: 2.h),
                Text(AppStrings.emailOrMobileNumber, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
                SizedBox(height: 2.h),
                CustomTextField(
                  hintText: 'Enter your email or number',
                  prefixIcon: Icons.email_rounded,
                ),
                SizedBox(height: 2.h),
                Text(AppStrings.password, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
                SizedBox(height: 2.h),
                CustomTextField(
                  hintText: 'Enter your password',
                  prefixIcon: Icons.lock,
                  obscureText: true,
                ),
                SizedBox(height: 0.5.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {Get.toNamed('/forgotPassword');},
                    child: Text(AppStrings.forgotPassword, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
                  ),
                ),
                SizedBox(height: 2.h),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20.w),
                  child: SizedBox(
                    width: double.infinity,
                    height: 6.h,
                    child: ElevatedButton(
                      onPressed: () {Get.toNamed('/home');},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.txtHeading,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(AppStrings.login, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),),
                    ),
                  ),
                ),
                SizedBox(height: 1.h),
                Align(alignment: Alignment.center, child: Text(AppStrings.orSignupWith, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor),),),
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
                        icon: const Icon(Icons.facebook, size: 30, color: AppTheme.blueColor,),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppStrings.doNotHaveAnAccount, style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor),),
                    TextButton(
                      onPressed: () {Get.toNamed('/signup');},
                      child: Text(AppStrings.signup, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold),),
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
