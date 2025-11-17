import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_styles.dart';
import '../../core/app_theme.dart';

class NotificationToggleRow extends StatefulWidget {
  final String title;
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const NotificationToggleRow({
    super.key,
    required this.title,
    this.initialValue = false,
    this.onChanged,
  });
  @override
  State<NotificationToggleRow> createState() => _NotificationToggleRowState();
}

class _NotificationToggleRowState extends State<NotificationToggleRow> {
  late bool isEnabled;

  @override
  void initState() {
    super.initState();
    isEnabled = widget.initialValue;
  }

  //-------------------------------------------------------------------------------------------------

  void toggle() {
    setState(() {
      isEnabled = !isEnabled;
    });
    widget.onChanged?.call(isEnabled);
  }

  //-------------------------------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.5.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: AppTheme.lightBlueColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.title,
              style: AppTextStyles.medium1.copyWith(color: AppTheme.secondaryColor, fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: toggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 24.w,
                height: 4.5.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: isEnabled ? AppTheme.greenColor : AppTheme.redColor,
                ),
                alignment: Alignment.center,
                child: Text(
                  isEnabled ? "Enabled" : "Disabled",
                  style: AppTextStyles.medium1.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
