import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import '../../core/app_theme.dart';
import '../../core/app_strings.dart';
import '../../widgets/home/custom_doctor_card.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> doctors = [
    {
      'name': 'Dr. Oilvia Turner, M.D.',
      'designation': 'Dermato-Endocrinology',
      'image': 'assets/images/person1.png',
      'isFavorite': false,
    },
    {
      'name': 'Dr. Alexandra, Ph.D.',
      'designation': 'Dermato-Genetics',
      'image': 'assets/images/person2.png',
      'isFavorite': false,
    },
    {
      'name': 'Dr. Michael, M.D.',
      'designation': 'NanoDermatology',
      'image': 'assets/images/person3.png',
      'isFavorite': false,
    },
    {
      'name': 'Dr. Sophia, Ph.D.',
      'designation': 'Cosmetic Bioengineering',
      'image': 'assets/images/person4.png',
      'isFavorite': false,
    },
  ];

  //--------------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return WillPopScope(onWillPop: () async {Get.offAllNamed('/home');return false;},
      child: SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          foregroundColor: AppTheme.txtHeading,
          backgroundColor: AppTheme.primaryColor,
          title:Text(AppStrings.chats, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),),
          centerTitle: true,
          elevation: 0,
        ),
        backgroundColor: AppTheme.primaryColor,
        body: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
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
              onTap: () {
                Get.toNamed('/chatDetail', arguments: {
                    'doctorName': doctor['name'],
                    'doctorImage': doctor['image'],
                  },
                );
              },
            );
          },
        ),
      ),
      ),
    );
  }
}
