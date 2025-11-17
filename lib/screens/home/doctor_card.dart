import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../widgets/home/custom_doctor_card.dart';

class DoctorList extends StatefulWidget {
  const DoctorList({super.key});

  @override
  State<DoctorList> createState() => _DoctorListState();
}

class _DoctorListState extends State<DoctorList> {
  List<Map<String, dynamic>> doctors = [
    {
      'name': 'Dr. Olivia Turner, M.D.',
      'designation': 'Dermato-Endocrinology',
      'image': 'assets/images/person1.png',
      'isFavorite': false,
    },
    {
      'name': 'Dr. Alexander, Ph.D.',
      'designation': 'Dermato-Genetics',
      'image': 'assets/images/person2.png',
      'isFavorite': false,
    },
    {
      'name': 'Dr. Sophia, Ph.D.',
      'designation': 'Cosmetic Bioengineering',
      'image': 'assets/images/person3.png',
      'isFavorite': false,
    },
    {
      'name': 'Dr. Michael, M.D.',
      'designation': 'Nano-Dermatology',
      'image': 'assets/images/person4.png',
      'isFavorite': false,
    },
  ];

  //--------------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: ListView.builder(
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          return DoctorCard(
            imagePath: doctor['image'],
            name: doctor['name'],
            designation: doctor['designation'],
            isFavorite: doctor['isFavorite'],
            onFavoriteTap: () {
              setState(() {
                doctor['isFavorite'] = !doctor['isFavorite'];
              });
            },
          );
        },
      ),
    );
  }
}
