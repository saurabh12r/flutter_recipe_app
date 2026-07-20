import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback pressed;

  const MyIconButton({super.key, required this.icon, required this.pressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        style: IconButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
            backgroundColor: Colors.white,
            fixedSize: Size(50.w, 50.w)),
        onPressed: pressed,
        icon: Icon(icon));
  }
}
