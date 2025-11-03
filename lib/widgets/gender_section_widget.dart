import 'package:flutter/material.dart';

class GenderSectionWidget extends StatelessWidget {
  const GenderSectionWidget({
    super.key,
    required this.image,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final String image;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff24263B) : const Color(0xff333244),
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: const Color(0xffEB1555), width: 2)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              width: 60,
              height: 60,
              color: isSelected ? const Color(0xffEB1555) : const Color(0xffFFFFFF),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: isSelected ? const Color(0xffEB1555) : const Color(0xff8B8C9E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}