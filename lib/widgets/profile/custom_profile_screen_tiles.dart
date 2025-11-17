import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';

class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 1.h),
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: AppTheme.lightBlueColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppTheme.greyColor.withOpacity(0.8),
              blurRadius: 8,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: AppTheme.txtHeading, size: 28),
            Expanded(
              child: Center(
                child: Text(title, style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading,fontWeight: FontWeight.bold),),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: AppTheme.backgroundColor, size: 20),
          ],
        ),
      ),
    );
  }
}
