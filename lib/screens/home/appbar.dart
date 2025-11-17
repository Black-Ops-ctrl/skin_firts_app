import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import '../../core/app_strings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});
  @override

  //--------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppTheme.primaryColor,
      elevation: 0,
      titleSpacing: 14,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage('assets/images/profile.png'),
              ),
              SizedBox(width: 2.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.appBar, style: AppTextStyles.medium1.copyWith(color: AppTheme.redColor),),
                  Text(AppStrings.johnDoe,style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor,fontWeight: FontWeight.bold),),
                ],
              ),
            ],
          ),
          Row(
            children: [
              _iconButton(Icons.notifications_outlined, onTap: () {Get.toNamed('/notifications');}),
              SizedBox(width: 2.w),
              _iconButton(Icons.settings_outlined,
                  onTap: () {Get.toNamed('/settings');}),
            ],
          ),
        ],
      ),
    );
  }

  //--------------------------------------------------------------------------------------------------------

  static Widget _iconButton(IconData icon, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.greyColor,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(8),
        child: Icon(icon, color: AppTheme.secondaryColor, size: 22,),
      ),
    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(60);
}