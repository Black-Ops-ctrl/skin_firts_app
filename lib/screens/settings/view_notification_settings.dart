import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../../core/app_theme.dart';
import '../../../widgets/settings/custom_notification_toggle.dart';
import '../../core/app_strings.dart';

class ViewNotifications extends StatefulWidget {
  const ViewNotifications({super.key});

  @override
  State<ViewNotifications> createState() => _ViewNotificationsState();
}

class _ViewNotificationsState extends State<ViewNotifications> {
  @override

  //------------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return  WillPopScope(onWillPop: () async {Get.back();return false;},
      child:SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: AppTheme.txtHeading,
          centerTitle: true,
          title: Text(AppStrings.notifications, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              NotificationToggleRow(title: AppStrings.generalNotifications),
              NotificationToggleRow(title: AppStrings.sound),
              NotificationToggleRow(title: AppStrings.vibrate),
              NotificationToggleRow(title: AppStrings.specialOffers),
              NotificationToggleRow(title: AppStrings.promoDiscounts),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
