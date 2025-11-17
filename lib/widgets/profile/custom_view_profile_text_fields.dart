import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_styles.dart';
import 'package:skin_firts_app/core/app_theme.dart';

class CustomProfileTextField extends StatelessWidget {
  final String value;
  final IconData icon;
  final bool readOnly;

  const CustomProfileTextField({
    super.key,
    required this.value,
    required this.icon,
    this.readOnly = true,
  });

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: readOnly,
      controller: TextEditingController(text: value),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: AppTheme.txtHeading),
        filled: true,
        fillColor: AppTheme.lightBlueColor,
        contentPadding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none,
        ),
      ),
      style: AppTextStyles.medium1.copyWith(color: AppTheme.txtHeading, fontWeight: FontWeight.bold,),
    );
  }
}
