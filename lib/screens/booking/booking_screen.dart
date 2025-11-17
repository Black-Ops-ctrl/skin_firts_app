import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/controller/booking & appointment_details_controller.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/booking/custom_booking_widgets.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final BookingController controller = Get.put(BookingController());
  @override

  //-----------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAllNamed('/home');
        return false;
      },
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppTheme.primaryColor,
            automaticallyImplyLeading: false,
            foregroundColor: AppTheme.txtHeading,
            elevation: 0,
            title: Text(AppStrings.allAppointment,
                style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold)),
          ),
          backgroundColor: AppTheme.primaryColor,
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TabButton(
                      title: AppStrings.upcoming,
                      isSelected:
                      controller.selectedTab.value == 'Upcoming',
                      onTap: () => controller.changeTab('Upcoming')),
                  SizedBox(width: 2.w),
                  TabButton(
                      title: AppStrings.cancelled,
                      isSelected:
                      controller.selectedTab.value == 'Cancelled',
                      onTap: () => controller.changeTab('Cancelled')),
                ],
              )),
              SizedBox(height: 2.h),
              Expanded(
                child: Obx(() {
                  final a = controller.appointments;
                  if (a.isEmpty) {
                    return Center(
                        child: Text('No appointments found',
                            style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor)));
                  }
                  return ListView.builder(
                      itemCount: a.length,
                      itemBuilder: (_, i) => AppointmentCard(a[i]));
                }),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
