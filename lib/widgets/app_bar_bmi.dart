import 'package:flutter/material.dart';

class AppBarBmi extends StatelessWidget implements PreferredSizeWidget {
  const AppBarBmi({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xff24263B),
      centerTitle: true,
      elevation: 10,
      shadowColor: Colors.black,
      title: const Text(
        "BMI Calculator",
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: Color(0xffFFFFFF),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}