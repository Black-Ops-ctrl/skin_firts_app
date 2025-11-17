import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';
import 'package:skin_firts_app/widgets/profile/custom_profile_screen_tiles.dart';

import '../../core/app_strings.dart';

class ViewSettings extends StatefulWidget{
  const ViewSettings({super.key});
  @override
  State<ViewSettings> createState() => _ViewSettingsState();
}

//----------------------------------------------------------------------------------------------------------

class _ViewSettingsState extends State<ViewSettings> {
  @override
  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child:SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          foregroundColor: AppTheme.txtHeading,
          backgroundColor: AppTheme.primaryColor,
          title: Text(AppStrings.settings,style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: Padding(padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 2.h),
            ProfileTile(icon: Icons.notifications, title: AppStrings.notificationSettings,
              onTap: () => Get.toNamed('/notifications'),
            ),
            ProfileTile(icon: Icons.key, title: AppStrings.passwordManager,
              onTap: () => Get.toNamed('/viewPwdManager'),
            ),
            ProfileTile(icon: Icons.key, title: AppStrings.deleteAccount,
              onTap: () => Get.toNamed('/pwdManager'),
            ),
          ],
        ),
        ),
      ),
      ),
    );
  }
}