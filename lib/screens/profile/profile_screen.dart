import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';
import 'package:skin_firts_app/core/app_strings.dart';
import '../../widgets/profile/custom_profile_screen_tiles.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override

  //----------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAllNamed('/home');
        return false;
      },
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppTheme.primaryColor,
            automaticallyImplyLeading: false,
            centerTitle: true,
            foregroundColor: AppTheme.txtHeading,
            title: Text(AppStrings.myProfile, style: AppTextStyles.medium2.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          backgroundColor: AppTheme.primaryColor,
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ProfileTile(
                  icon: Icons.person,
                  title: AppStrings.profile,
                  onTap: () => Get.toNamed('/viewProfile'),
                ),
                ProfileTile(
                  icon: Icons.settings,
                  title: AppStrings.settings,
                  onTap: () => Get.toNamed('/settings'),
                ),
                ProfileTile(
                  icon: Icons.favorite,
                  title: AppStrings.favorite,
                  onTap: () => Get.toNamed('/about'),
                ),
                ProfileTile(
                  icon: Icons.lock,
                  title: AppStrings.privacyPolicy,
                  onTap: () => Get.toNamed('/privacy'),
                ),
                ProfileTile(
                  icon: Icons.credit_card_sharp,
                  title: AppStrings.paymentMethod,
                  onTap: () => Get.toNamed('/notifications'),
                ),
                ProfileTile(
                  icon: Icons.help_outline,
                  title: AppStrings.helpSupport,
                  onTap: () {},
                ),
                ProfileTile(
                  icon: Icons.logout,
                  title: AppStrings.logout,
                  onTap: () => Get.toNamed('/logout'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
