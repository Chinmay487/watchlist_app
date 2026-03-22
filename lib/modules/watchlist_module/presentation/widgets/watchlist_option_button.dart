import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WatchilistOptionButton extends StatelessWidget {
  const WatchilistOptionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final VoidCallback onPressed;
  final Icon icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      //  () {
      //   Navigator.of(context).pushNamed(AppRoutes.editWatchListScreen);
      // },
      icon: icon, // Icon(Icons.edit, size: 25.0),
      label: Text(
        label, // "Edit",
        style: TextStyle(fontSize: 16.sp),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xffBDBDBD),
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0.r),
        ),
        foregroundColor: Colors.black,
      ),
    );
  }
}
