import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../../controller/booking & appointment_details_controller.dart';
import '../../../../core/app_styles.dart';
import '../../../../core/app_theme.dart';

class TabButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  const TabButton(
      {super.key, required this.title, required this.isSelected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.backgroundColor : AppTheme.lightBlueColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(title,
            style: TextStyle(
                color: isSelected
                    ? AppTheme.primaryColor
                    : AppTheme.secondaryColor,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}

//-------------------------------------------------------------------------------------------------

class AppointmentCard extends StatelessWidget {
  final Booking booking;
  const AppointmentCard(this.booking, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<BookingController>();
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(20)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CircleAvatar(radius: 30, backgroundImage: AssetImage(booking.imagePath)),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(booking.name, style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                Text(booking.designation, style: AppTextStyles.small2.copyWith(color: AppTheme.primaryColor)),
                SizedBox(height: 1.h),
                Row(children: [
                  Icon(Icons.calendar_today, size: 15, color: AppTheme.primaryColor),
                  SizedBox(width: 1.w),
                  Text(booking.date, style: AppTextStyles.small2.copyWith(color: AppTheme.primaryColor)),
                  SizedBox(width: 2.w),
                  Icon(Icons.access_time, size: 15, color: AppTheme.primaryColor),
                  SizedBox(width: 1.w),
                  Text(booking.time, style: AppTextStyles.small2.copyWith(color: AppTheme.primaryColor)),
                ]),
                SizedBox(height: 1.5.h),
                Row(children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => showAppointmentDetails(),
                      child: Container(
                        height: 4.h,
                        decoration: BoxDecoration(
                            color: AppTheme.greenColor,
                            borderRadius: BorderRadius.circular(24)),
                        child: Center(
                            child: Text('Details', style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold))),
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  GestureDetector(
                    onTap: () => cancelDialog(context, c, booking),
                    child: CircleAvatar(
                        radius: 15,
                        backgroundColor: AppTheme.redColor,
                        child: Icon(Icons.close, color: AppTheme.primaryColor, size: 18)),
                  ),
                ]),
              ]),
        ),
      ]),
    );
  }
}

//-------------------------------------------------------------------------------------------------

void showAppointmentDetails() {
  final c = Get.find<AppointmentDetailController>();
  Get.dialog(Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    child: Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(24)),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(
            child: Text('Appointment Details', style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold))),
        SizedBox(height: 2.h),
        DetailRow('Full Name', c.fullName.value),
        DetailRow('Phone Number', c.phoneNumber.value),
        DetailRow('Age', c.age.value),
        DetailRow('Patient', c.patientType.value),
        DetailRow('Date', c.date.value),
        DetailRow('Time', c.time.value),
        SizedBox(height: 2.h),
        Align(
          alignment: Alignment.center,
          child: ElevatedButton(
            onPressed: () => Get.back(),
            style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.redColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.h)),
            child: Text('Close', style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
          ),
        ),
      ]),
    ),
  ));
}

//-------------------------------------------------------------------------------------------------

class DetailRow extends StatelessWidget {
  final String label, value;
  const DetailRow(this.label, this.value, {super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$label:', style: AppTextStyles.medium.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold)),
          Text(value, style: AppTextStyles.medium.copyWith(
              color: AppTheme.secondaryColor)),
        ],
      ),
    );
  }
}

//-------------------------------------------------------------------------------------------------

void cancelDialog(BuildContext context, BookingController c, Booking b) {
  final isCancelled = c.selectedTab.value == 'Cancelled';
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: AppTheme.lightBlueColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(
          isCancelled
              ? 'Remove this cancelled appointment?'
              : 'Are you sure you want to cancel this appointment?',
          style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor)),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('No', style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading))),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.backgroundColor,
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
          onPressed: () {
            if (isCancelled) {
              c.removeCancelledAppointment(b);
              Get.snackbar('Removed', 'Appointment removed successfully',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: AppTheme.backgroundColor,
                  colorText: AppTheme.primaryColor);
            } else {
              c.cancelAppointment(b);
              Get.snackbar('Cancelled', 'Your appointment has been Cancelled',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: AppTheme.backgroundColor,
                  colorText: AppTheme.primaryColor);
            }
            Navigator.pop(context);
          },
          child: Text('Yes', style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor)),
        ),
      ],
    ),
  );
}
