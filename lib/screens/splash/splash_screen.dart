import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';
import 'package:skin_firts_app/core/app_strings.dart';
import '../../controller/splash_controller.dart';
class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController());
  @override

  //----------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 40.w,
                height: 40.w,
              ),
              SizedBox(height: 2.h),
              Text(AppStrings.appName, style: AppTextStyles.large1.copyWith(color: AppTheme.primaryColor,),),
              SizedBox(height: 1.h),
              Text(AppStrings.dermatologyCenter, style:AppTextStyles.medium1.copyWith(color:AppTheme.primaryColor,
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
