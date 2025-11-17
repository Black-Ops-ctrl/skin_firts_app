import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skin_firts_app/core/app_strings.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import 'appbar.dart';
import 'image_slider.dart';
import 'calendar.dart';
import 'doctor_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime? lastPressed;
  final fToast = FToast();

  @override
  void initState() {
    super.initState();
    fToast.init(context);
  }

  //--------------------------------------------------------------------------------------------------------

  void _showExitToast() {
    fToast.removeQueuedCustomToasts();
    fToast.showToast(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: AppTheme.secondaryColor,
        ),
        child: Text(AppStrings.pressAgain, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor),),
      ),
      gravity: ToastGravity.CENTER,
      toastDuration: const Duration(seconds: 2),
    );
  }

 //--------------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();
        if (lastPressed == null || now.difference(lastPressed!) > const Duration(seconds: 2)) {
          lastPressed = now;
          _showExitToast();
          return false;
        }
        await Future.delayed(const Duration(milliseconds: 100));
        if (Platform.isAndroid) {
          Get.offAllNamed('/home');
          SystemNavigator.pop();
        } else {
          exit(0);
        }
        return true;
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppTheme.primaryColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(),
                SizedBox(height: 2.h),
                ImageSlider(),
                SizedBox(height: 2.h),
                Container(
                  height: 41.h,
                  width: 95.w,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
                  clipBehavior: Clip.antiAlias,
                  child:Calendar(),
                ),
                SizedBox(height: 2.h),
                SizedBox(height: 23.5.h, width: 90.w, child: const DoctorList()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
