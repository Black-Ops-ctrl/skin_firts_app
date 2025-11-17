import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/appointment/custom_appointment_list_view.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});
  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  final List<Map<String, dynamic>> doctors = [
    {'name': 'Dr. Olivia Turner, M.D.', 'designation': 'Dermato-Endocrinology', 'image': 'assets/images/person1.png', 'experience': '2+','profile':'Focus: Expert in managing skin disorders linked to endocrine issues such as thyroid or adrenal dysfunction, offering tailored hormonal skincare treatments.'},
    {'name': 'Dr. Alexandra, Ph.D.', 'designation': 'Dermato-Genetics', 'image': 'assets/images/person2.png', 'experience': '5+','profile':'Focus: Expert in identifying the link between genes and skin conditions, providing personalized care based on genetic profiles. Works on prevention and management of hereditary skin diseases.'},
    {'name': 'Dr. Michael, M.D.', 'designation': 'NanoDermatology', 'image': 'assets/images/person3.png', 'experience': '10+','profile':'Expert in nano-based therapies for dermatology, developing targeted solutions for acne, aging, and pigmentation using innovative nanomaterials.'},
    {'name': 'Dr. Sophia, Ph.D.', 'designation': 'Cosmetic Bioengineering', 'image': 'assets/images/person4.png', 'experience': '9+','profile':'Focus: Expert in developing bioengineered skincare solutions using natural compounds and biotechnology to achieve long-lasting aesthetic results.'},
  ];

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return WillPopScope(onWillPop: () async {Get.offAllNamed('/home');return false;},
      child: SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          foregroundColor: AppTheme.txtHeading,
          backgroundColor: AppTheme.primaryColor,
          centerTitle: true,
          elevation: 0,
          title: Text(AppStrings.appointmentBooking, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold)),
        ),
        backgroundColor: AppTheme.primaryColor,
        body: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: doctors.length,
          itemBuilder: (context, index) {
            final d = doctors[index];
            return AppointmentListview(
              imagePath: d['image'],
              name: d['name'],
              designation: d['designation'],
              experience: d['experience'],
              profile: d['profile'],
            );
          },
        ),
      ),
      ),
    );
  }
}
