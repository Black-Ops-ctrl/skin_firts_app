import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import '../../controller/calendar(homeScreen)_controller.dart';
import '../../core/app_theme.dart';
import '../../core/app_styles.dart';

class Calendar extends StatelessWidget {
  Calendar({super.key});

  final CalendarController controller = Get.put(CalendarController());
  final List<String> timeSlots = List.generate(
    9,
        (index) => DateFormat('h a').format(DateTime(2025, 1, 1, 9 + index)),
  );
  @override

  //--------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBlueColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: const BoxDecoration(color: AppTheme.lightBlueColor),
              child: SizedBox(
                height: 80,
                child: Obx(() => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.weekDays.length,
                  itemBuilder: (context, index) {
                    final day = controller.weekDays[index];
                    final isSelected = controller.isSelected(day['dateObj']);
                    final isAppointment = controller.isAppointmentDay(day['fullDate']);
                    return GestureDetector(
                      onTap: () => controller.selectDate(day['dateObj']),
                      child: Container(
                        width: 15.w,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          color: isAppointment ? AppTheme.blueColor : AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(day['date'], style: AppTextStyles.medium1.copyWith(
                              color: isAppointment ? AppTheme.primaryColor : AppTheme.secondaryColor,
                              fontWeight: FontWeight.bold,
                            )),
                            Text(day['day'], style: AppTextStyles.medium.copyWith(
                              color: isAppointment ? AppTheme.primaryColor : AppTheme.secondaryColor,
                            )),
                          ],
                        ),
                      ),
                    );
                  },
                )),
              ),
            ),
            SizedBox(height: 0.5.h),
            Obx(() {
              final selected = controller.selectedDate.value;
              final formattedDay = DateFormat('EEE').format(selected).toUpperCase();
              final formattedDate = DateFormat('d').format(selected);
              final isToday = DateUtils.isSameDay(selected, DateTime.now());
              return Text(
                isToday ? '$formattedDate $formattedDay - Today' : '$formattedDate $formattedDay',
                style: AppTextStyles.medium1.copyWith(
                  color: AppTheme.redColor,
                  fontWeight: FontWeight.bold,
                ),
              );
            }),
            SizedBox(height: 0.5.h),
            Expanded(
              child: Obx(() {
                final selectedKey = DateFormat('yyyy-MM-dd').format(controller.selectedDate.value);
                final appointments = controller.getAppointments(selectedKey);
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  itemCount: timeSlots.length,
                  itemBuilder: (context, index) {
                    final time = timeSlots[index];
                    final appt = appointments.firstWhereOrNull((a) => a.time == time);
                    return appt != null
                        ? _buildAppointment(time: appt.time, doctorName: appt.doctorName, description: appt.designation)
                        : _buildTimeSlot(time);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  //--------------------------------------------------------------------------------------------------------

  Widget _buildTimeSlot(String time) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      children: [
        SizedBox(
          width: 15.w,
          child: Text(time, style: AppTextStyles.medium1.copyWith(
            color: AppTheme.txtHeading,
            fontWeight: FontWeight.bold,
          )),
        ),
        const Expanded(child: Divider(color: AppTheme.greenColor, thickness: 1.5)),
      ],
    ),
  );

  //--------------------------------------------------------------------------------------------------------

  Widget _buildAppointment({required String time, required String doctorName, required String description}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 16.w,
          child: Text(time, style: AppTextStyles.medium1.copyWith(
            color: AppTheme.txtHeading,
            fontWeight: FontWeight.bold,
          )),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: AppTheme.redColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctorName, style: AppTextStyles.medium1.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                )),
                const SizedBox(height: 5),
                Text(description, style: AppTextStyles.medium.copyWith(color: AppTheme.primaryColor)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
