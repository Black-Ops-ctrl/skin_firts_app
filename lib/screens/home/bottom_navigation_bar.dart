import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:skin_firts_app/screens/appointment/appointment_screen.dart';
import 'package:skin_firts_app/screens/booking/booking_screen.dart';
import 'package:skin_firts_app/screens/chats/chat_screen.dart';
import '../../core/app_theme.dart';
import '../profile/profile_screen.dart';
import 'home_screen.dart';

class BottomBarView extends StatefulWidget {
  const BottomBarView({super.key});
  @override
  State<BottomBarView> createState() => _BottomBarViewState();
}

class _BottomBarViewState extends State<BottomBarView> {
  int page = 0;
  final List<Widget> pagesList = const [
    HomeScreen(),
    ChatScreen(),
    AppointmentScreen(),
    BookingScreen(),
    ProfileScreen(),
  ];
  @override

  //--------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: pagesList[page],
      bottomNavigationBar: Material(
        elevation: 0,
        color: Colors.transparent,
        child: CurvedNavigationBar(
          backgroundColor: AppTheme.primaryColor,
          index: page,
          animationDuration: const Duration(milliseconds: 300),
          color: AppTheme.backgroundColor,
          buttonBackgroundColor: AppTheme.backgroundColor,
          height: 70,
          items: <Widget>[
            Icon(Icons.home, size: 30, color: AppTheme.primaryColor),
            Icon(Icons.chat, size: 30, color: AppTheme.primaryColor),
            Icon(Icons.calendar_month_outlined, size: page == 2 ? 35 : 30, color: AppTheme.primaryColor,),
            Icon(Icons.book_online_rounded, size: 30, color: AppTheme.primaryColor),
            Icon(Icons.person, size: 30, color: AppTheme.primaryColor),
          ],
          onTap: (index) {
            setState(() {
              page = index;
            });
          },
        ),
      ),
    );
  }
}
