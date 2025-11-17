import 'package:get/get.dart';
import 'calendar(homeScreen)_controller.dart';

class BookingController extends GetxController {
  RxString selectedTab = 'Upcoming'.obs;
  RxList<Booking> upcomingAppointments = <Booking>[].obs;
  RxList<Booking> cancelledAppointments = <Booking>[].obs;
  final CalendarController calendarController = Get.find<CalendarController>();
  //--------------------------------------------------------------------------------------------------------
  void addAppointment(Booking booking) {
    upcomingAppointments.add(booking);}
  //--------------------------------------------------------------------------------------------------------
  void cancelAppointment(Booking booking) {
    upcomingAppointments.remove(booking);
    cancelledAppointments.add(booking);
    final dateKey = booking.date.trim();
    calendarController.removeAppointment(
      dateKey,
      Appointment(
        doctorName: booking.name,
        designation: booking.designation,
        time: booking.time,
      ),
    );
  }
  //--------------------------------------------------------------------------------------------------------
  void removeCancelledAppointment(Booking booking) {
    cancelledAppointments.remove(booking);
  }
  //--------------------------------------------------------------------------------------------------------
  void changeTab(String tabName) {
    selectedTab.value = tabName;
  }
  //--------------------------------------------------------------------------------------------------------
  List<Booking> get appointments =>
      selectedTab.value == 'Upcoming'
          ? upcomingAppointments
          : cancelledAppointments;
}
//----------------------------------------------------------------------------------------------------------
class Booking {
  final String imagePath;
  final String name;
  final String designation;
  final String date;
  final String time;

  Booking({
    required this.imagePath,
    required this.name,
    required this.designation,
    required this.date,
    required this.time,
  });
}
//--------------------------------------------------------------------------------------------------------
class AppointmentDetailController extends GetxController {
  // Form fields
  RxString fullName = ''.obs;
  RxString phoneNumber = ''.obs;
  RxString age = ''.obs;
  RxString patientType = ''.obs;
  RxString date = ''.obs;
  RxString time = ''.obs;
  bool get isFormComplete =>
      fullName.isNotEmpty &&
          phoneNumber.isNotEmpty &&
          age.isNotEmpty &&
          patientType.isNotEmpty &&
          date.isNotEmpty &&
          time.isNotEmpty;
  //--------------------------------------------------------------------------------------------------------
  void setAppointmentDetails({
    required String fullName,
    required String phoneNumber,
    required String age,
    required String patientType,
    required String date,
    required String time,
  }) {
    this.fullName.value = fullName;
    this.phoneNumber.value = phoneNumber;
    this.age.value = age;
    this.patientType.value = patientType;
    this.date.value = date;
    this.time.value = time;
  }
  //--------------------------------------------------------------------------------------------------------
  void clearDetails() {
    fullName.value = '';
    phoneNumber.value = '';
    age.value = '';
    patientType.value = '';
    date.value = '';
    time.value = '';
  }
}
