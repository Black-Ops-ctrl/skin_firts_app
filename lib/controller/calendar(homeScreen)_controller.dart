import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Appointment {
  final String doctorName;
  final String designation;
  final String time;
  Appointment({
    required this.doctorName,
    required this.designation,
    required this.time,
  });
}
//--------------------------------------------------------------------------------------------------------
class CalendarController extends GetxController {
  var weekDays = <Map<String, dynamic>>[].obs;
  var selectedDate = DateTime.now().obs;
  var appointments = <String, List<Appointment>>{}.obs;
  @override
  void onInit() {
    super.onInit();
    _generateWeekDays();
  }
  //--------------------------------------------------------------------------------------------------------
  void _generateWeekDays() {
    DateTime now = DateTime.now();
    DateTime monday = now.subtract(Duration(days: now.weekday - 1));
    weekDays.clear();
    for (int i = 0; i < 7; i++) {
      DateTime day = monday.add(Duration(days: i));
      weekDays.add({
        'day': DateFormat('EEE').format(day),
        'date': day.day.toString(),
        'fullDate': DateFormat('yyyy-MM-dd').format(day),
        'dateObj': day,
      });
    }
  }
  //--------------------------------------------------------------------------------------------------------
  void selectDate(DateTime date) => selectedDate.value = date;
  bool isSelected(DateTime date) =>
      DateUtils.isSameDay(date, selectedDate.value);
  bool isAppointmentDay(String fullDate) =>
      appointments[fullDate]?.isNotEmpty ?? false;
  List<Appointment> getAppointments(String dateKey) =>
      appointments[dateKey] ?? [];
  void addAppointment(String dateKey, Appointment appointment) {
    if (!appointments.containsKey(dateKey)) appointments[dateKey] = [];
    appointments[dateKey]!.add(appointment);
    appointments.refresh();
  }
  //--------------------------------------------------------------------------------------------------------
  void removeAppointment(String dateKey, Appointment appointment) {
    bool removed = false;
    if (appointments.containsKey(dateKey)) {
      appointments[dateKey]!.removeWhere((a) =>
      a.doctorName == appointment.doctorName &&
          a.designation == appointment.designation &&
          a.time == appointment.time);
      removed = true;
    }
    if (!removed) {
      appointments.forEach((key, list) {
        list.removeWhere((a) =>
        a.doctorName == appointment.doctorName &&
            a.designation == appointment.designation &&
            a.time == appointment.time);
      });}
    appointments.refresh();
  }
}
