import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';

class DoctorCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String designation;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  const DoctorCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.designation,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap
  });

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: AppTheme.greyColor, blurRadius: 8, offset: const Offset(0, 3),),],
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 26,
                backgroundImage: AssetImage(imagePath),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                decoration: BoxDecoration(color: AppTheme.primaryColor, borderRadius: BorderRadius.circular(16),),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold,),),
                    SizedBox(height: 0.5.h),
                    Text(designation, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold,),),
                  ],
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? AppTheme.redColor : AppTheme.primaryColor,
              ),
              onPressed: onFavoriteTap,
            ),
          ],
        ),
      ),
    );  }
}

