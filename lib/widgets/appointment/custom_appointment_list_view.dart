import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_strings.dart';
import '../../core/app_styles.dart';
import '../../core/app_theme.dart';
import 'custom_doctor_review_dialogue.dart';
import 'custom_appointment_dialogue.dart';

class AppointmentListview extends StatelessWidget {
  final String imagePath, name, designation, experience, profile;
  const AppointmentListview({super.key, required this.imagePath, required this.name, required this.designation, required this.experience, required this.profile});

  //-------------------------------------------------------------------------------------------------

  void _onBookNow(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AppointmentDialogue(imagePath: imagePath, name: name, designation: designation,),);
  }

  void _onReview(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => DoctorReviewDialog(imagePath: imagePath, name: name, designation: designation, experience: experience, profile: profile,),);
  }

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppTheme.greyColor, blurRadius: 8, offset: const Offset(3, 3))],
      ),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            Padding(
              padding: EdgeInsets.only(top: 2.h),
              child: CircleAvatar(radius: 26, backgroundImage: AssetImage(imagePath)),
            ),
            Container(
              width: 65.w,
              margin:  EdgeInsets.symmetric(vertical: 1.2.h),
              padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
              decoration: BoxDecoration(color: AppTheme.primaryColor, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(name, style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold)),
                    Text(designation, style: AppTextStyles.medium.copyWith(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold)),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: Text('$experience\nExperience', textAlign: TextAlign.center, style: AppTextStyles.small2.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold)),
                ),
              ]),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.only(left: 90, bottom: 4),
            child: Row(children: [
              ElevatedButton(
                onPressed: () => _onBookNow(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.redColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)), padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24)),
                child: Text(AppStrings.bookNow, style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor)),
              ),
              SizedBox(width: 2.w),
              ElevatedButton(
                onPressed: () => _onReview(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.greenColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)), padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24)),
                child: Text(AppStrings.review, style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor)),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
