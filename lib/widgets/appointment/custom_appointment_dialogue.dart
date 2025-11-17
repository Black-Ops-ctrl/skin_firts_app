import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import '../../controller/booking & appointment_details_controller.dart';
import '../../controller/calendar(homeScreen)_controller.dart';
import '../../core/app_theme.dart';
import '../../core/app_styles.dart';

class AppointmentDialogue extends StatefulWidget {
  final String imagePath, name, designation;
  const AppointmentDialogue({super.key, required this.imagePath, required this.name, required this.designation});

  @override
  State<AppointmentDialogue> createState() => _AppointmentDialogueState();
}

class _AppointmentDialogueState extends State<AppointmentDialogue> with SingleTickerProviderStateMixin {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final RxString patientType = 'Yourself'.obs;
  DateTime? selectedDate;
  String? selectedTime;
  late final AnimationController _btnAnimController;
  final CalendarController calendarController = Get.find<CalendarController>();
  final BookingController bookingController = Get.find<BookingController>();
  final appointmentDetailController = Get.put(AppointmentDetailController());
  RxBool isFormComplete = false.obs;

  //-------------------------------------------------------------------------------------------------

  @override
  void initState() {
    super.initState();
    _btnAnimController = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 100),
        lowerBound: 0.0,
        upperBound: 0.06);
    fullNameController.addListener(_checkForm);
    phoneController.addListener(_checkForm);
    ageController.addListener(_checkForm);
  }

  //-------------------------------------------------------------------------------------------------

  void _checkForm() {
    isFormComplete.value =
        fullNameController.text.isNotEmpty &&
            phoneController.text.isNotEmpty &&
            ageController.text.isNotEmpty &&
            selectedDate != null &&
            selectedTime != null;
  }

  //-------------------------------------------------------------------------------------------------

  @override
  void dispose() {
    _btnAnimController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    ageController.dispose();
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  //-------------------------------------------------------------------------------------------------

  Future<void> _openCalendarDialog() async {
    final now = DateTime.now();
    List<DateTime> allowed = [];
    DateTime temp = now;

    while (allowed.length < 5) {
      if (temp.weekday != DateTime.saturday &&
          temp.weekday != DateTime.sunday) {
        allowed.add(DateTime(temp.year, temp.month, temp.day));
      }
      temp = temp.add(const Duration(days: 1));
    }
    DateTime tempSelected = selectedDate ?? allowed.first;
    await showDialog(
      context: context,
      builder: (ctx) =>
          Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24)),
            child: StatefulBuilder(builder: (c, setC) {
              return Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(24)),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('Select Date', style: AppTextStyles.medium1.copyWith(
                      color: AppTheme.txtHeading, fontWeight: FontWeight.bold)),
                  SizedBox(height: 2.h),
                  Wrap(
                    spacing: 3.w,
                    runSpacing: 2.h,
                    alignment: WrapAlignment.center,
                    children: allowed.map((d) {
                      final isSelected = tempSelected.year == d.year &&
                          tempSelected.month == d.month &&
                          tempSelected.day == d.day;
                      return GestureDetector(
                        onTap: () => setC(() => tempSelected = d),
                        child: Container(
                          width: 18.w,
                          height: 18.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? AppTheme.redColor : AppTheme
                                .txtHeading.withOpacity(0.06),
                            shape: BoxShape.circle,
                            boxShadow: isSelected ? [
                              BoxShadow(color: AppTheme.secondaryColor,
                                  blurRadius: 6,
                                  offset: const Offset(2, 2))
                            ] : null,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(DateFormat('EEE').format(d),
                                  style: AppTextStyles.small2.copyWith(
                                      color: isSelected
                                          ? AppTheme.primaryColor
                                          : AppTheme.backgroundColor)),
                              SizedBox(height: 0.5.h),
                              Text(DateFormat('d').format(d),
                                  style: AppTextStyles.medium.copyWith(
                                      color: isSelected
                                          ? AppTheme.primaryColor
                                          : AppTheme.backgroundColor,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 3.h),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _dialogButton('Cancel', AppTheme.redColor, () =>
                            Navigator.pop(ctx)),
                        _dialogButton('OK', AppTheme.greenColor, () {
                          setState(() {
                            selectedDate = tempSelected;
                            dateController.text =
                                DateFormat('dd MMM yyyy').format(tempSelected);
                          });
                          _checkForm();
                          Navigator.pop(ctx);
                        }),
                      ]),
                ]),
              );
            }),
          ),
    );
  }

  //-------------------------------------------------------------------------------------------------

  Future<void> _openTimeDialog() async {
    final times = ['9 AM', '10 AM', '11 AM', '12 PM', '1 PM', '2 PM', '3 PM', '4 PM', '5 PM'];
    String tempSelected = selectedTime ?? times.first;
    await showDialog(
      context: context,
      builder: (ctx) =>
          Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24)),
            child: StatefulBuilder(builder: (c, setC) {
              return Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(24)),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('Select Time', style: AppTextStyles.medium1.copyWith(
                      color: AppTheme.txtHeading, fontWeight: FontWeight.bold)),
                  SizedBox(height: 2.h),
                  Wrap(
                    spacing: 3.w,
                    runSpacing: 2.h,
                    alignment: WrapAlignment.center,
                    children: times.map((t) {
                      final isSelected = tempSelected == t;
                      return GestureDetector(
                        onTap: () => setC(() => tempSelected = t),
                        child: Container(
                          width: 22.w,
                          height: 10.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? AppTheme.redColor : AppTheme
                                .txtHeading.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: isSelected ? [
                              BoxShadow(color: AppTheme.secondaryColor,
                                  blurRadius: 6,
                                  offset: const Offset(2, 2))
                            ] : null,
                          ),
                          child: Text(t, style: AppTextStyles.medium.copyWith(
                              color: isSelected
                                  ? AppTheme.primaryColor
                                  : AppTheme.backgroundColor,
                              fontWeight: FontWeight.bold)),
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 3.h),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _dialogButton('Cancel', AppTheme.redColor, () =>
                            Navigator.pop(ctx)),
                        _dialogButton('OK', AppTheme.greenColor, () {
                          setState(() {
                            selectedTime = tempSelected;
                            timeController.text = tempSelected;
                          });
                          _checkForm();
                          Navigator.pop(ctx);
                        }),
                      ]),
                ]),
              );
            }),
          ),
    );
  }

  //-------------------------------------------------------------------------------------------------

  Widget _dialogButton(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTapDown: (_) => _btnAnimController.forward(),
      onTapUp: (_) {
        _btnAnimController.reverse();
        onTap();
      },
      onTapCancel: () => _btnAnimController.reverse(),
      child: AnimatedBuilder(
        animation: _btnAnimController,
        builder: (context, child) {
          final scale = 1 - _btnAnimController.value;
          return Transform.scale(
            scale: scale,
            child: Container(
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.4.h),
              child: Text(text, style: AppTextStyles.medium.copyWith(
                  color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }

  //-------------------------------------------------------------------------------------------------

  Widget _buildLabel(String text) =>
      Align(alignment: Alignment.centerLeft,
          child: Text(text, style: AppTextStyles.medium.copyWith(
              color: AppTheme.txtHeading, fontWeight: FontWeight.bold)));

  Widget _buildTextField(TextEditingController controller, TextInputType type,
      {required int maxLength, required RegExp regex}) {
    return TextField(
      controller: controller,
      maxLength: maxLength,
      keyboardType: type,
      inputFormatters: [FilteringTextInputFormatter.allow(regex)],
      style: TextStyle(color: AppTheme.secondaryColor),
      decoration: InputDecoration(
        counterText: '',
        filled: true,
        fillColor: AppTheme.primaryColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24.0),
            borderSide: BorderSide(
                color: AppTheme.backgroundColor, width: 1.5)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24.0),
            borderSide: BorderSide(
                color: AppTheme.backgroundColor, width: 1.5)),
      ),
    );
  }


//-------------------------------------------------------------------------------------------------

  Widget _calendarField(TextEditingController controller, String hint,
      IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: TextField(
          controller: controller,
          style: TextStyle(color: AppTheme.secondaryColor),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.medium.copyWith(
                color: AppTheme.secondaryColor),
            filled: true,
            fillColor: AppTheme.primaryColor,
            suffixIcon: Icon(icon, color: AppTheme.backgroundColor),
            contentPadding: EdgeInsets.symmetric(
                horizontal: 3.w, vertical: 1.h),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.0),
                borderSide: BorderSide(
                    color: AppTheme.backgroundColor, width: 1.5)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.0),
                borderSide: BorderSide(
                    color: AppTheme.backgroundColor, width: 1.5)),
          ),
        ),
      ),
    );
  }

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(6.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(color: AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(24)),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            CircleAvatar(
                radius: 40, backgroundImage: AssetImage(widget.imagePath)),
            SizedBox(height: 1.5.h),
            Text(widget.name, style: AppTextStyles.medium1.copyWith(
                color: AppTheme.secondaryColor, fontWeight: FontWeight.bold)),
            Text(widget.designation, style: AppTextStyles.medium.copyWith(
                color: AppTheme.secondaryColor)),
            SizedBox(height: 2.h),
            _buildLabel('Full Name'),
            _buildTextField(
                fullNameController, TextInputType.name, maxLength: 15,
                regex: RegExp(r"[a-zA-Z\s]")),
            SizedBox(height: 1.5.h),
            _buildLabel('Phone Number'),
            _buildTextField(
                phoneController, TextInputType.number, maxLength: 11,
                regex: RegExp(r"[0-9]")),
            SizedBox(height: 1.5.h),
            _buildLabel('Age'),
            _buildTextField(ageController, TextInputType.number, maxLength: 2,
                regex: RegExp(r"[0-9]")),
            SizedBox(height: 1.5.h),
            _buildLabel('Patient'),
            Obx(() =>
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  decoration: BoxDecoration(color: AppTheme.backgroundColor,
                      borderRadius: BorderRadius.circular(24)),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: patientType.value,
                      isExpanded: true,
                      icon: Icon(
                          Icons.arrow_drop_down, color: AppTheme.primaryColor),
                      dropdownColor: AppTheme.backgroundColor,
                      borderRadius: BorderRadius.circular(24),
                      style: TextStyle(color: AppTheme.primaryColor),
                      items: ['Yourself', 'Another Person']
                          .map((type) =>
                          DropdownMenuItem(value: type, child: Text(type)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) patientType.value = value;
                      },
                    ),
                  ),
                ),),
            SizedBox(height: 1.5.h),
            _buildLabel('Select Date'),
            _calendarField(dateController, 'Choose Date', Icons.calendar_today,
                _openCalendarDialog),
            SizedBox(height: 1.5.h),
            _buildLabel('Select Time'),
            _calendarField(timeController, 'Choose Time', Icons.access_time,
                _openTimeDialog),
            SizedBox(height: 2.h),
            Obx(() =>
                ElevatedButton(
                  onPressed: isFormComplete.value
                      ? () {
                    final dateKey = DateFormat('yyyy-MM-dd').format(
                        selectedDate!);
                    final formattedDate = DateFormat('dd MMM yyyy').format(
                        selectedDate!);
                    calendarController.addAppointment(
                      dateKey,
                      Appointment(
                        doctorName: widget.name,
                        designation: widget.designation,
                        time: selectedTime!,
                      ),
                    );
                    bookingController.addAppointment(
                      Booking(
                        imagePath: widget.imagePath,
                        name: widget.name,
                        designation: widget.designation,
                        time: selectedTime!,
                        date: formattedDate,
                      ),
                    );
                    appointmentDetailController.setAppointmentDetails(
                      fullName: fullNameController.text,
                      phoneNumber: phoneController.text,
                      age: ageController.text,
                      patientType: patientType.value,
                      date: formattedDate,
                      time: selectedTime!,
                    );
                    Get.back();
                    Get.snackbar(
                      'Success', 'Appointment booked successfully!',
                      snackPosition: SnackPosition.TOP,
                      backgroundColor: AppTheme.backgroundColor,
                      colorText: AppTheme.primaryColor,
                      borderRadius: 14.0,
                      margin: const EdgeInsets.all(12.0),
                      duration: const Duration(seconds: 3),
                      animationDuration: const Duration(milliseconds: 300),
                      borderWidth: 2.0,
                      borderColor: AppTheme.primaryColor,
                    );
                  } : () =>
                      Get.snackbar(
                        'Error',
                        'All fields are required',
                        snackPosition: SnackPosition.TOP,
                        backgroundColor: AppTheme.backgroundColor,
                        colorText: AppTheme.primaryColor,
                        borderRadius: 14.0,
                        margin: const EdgeInsets.all(12.0),
                        duration: const Duration(seconds: 3),
                        animationDuration: const Duration(milliseconds: 300),
                        borderWidth: 2.0,
                        borderColor: AppTheme.primaryColor,
                      ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.backgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: EdgeInsets.symmetric(
                        horizontal: 10.w, vertical: 1.5.h),
                    elevation: 3,
                  ),
                  child: Text('Book', style: AppTextStyles.medium1.copyWith(
                      color: AppTheme.primaryColor),),
                ),),
          ]),),),);
  }
}


