import 'package:flutter/material.dart';

class WeightAndAgeWidget extends StatelessWidget {
  const WeightAndAgeWidget({
    super.key,
    required this.title,
    required this.value,
    required this.onPressedAdd,
    required this.onPressedRemove,
  });

  final String title;
  final int value;
  final VoidCallback onPressedAdd;
  final VoidCallback onPressedRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff333244),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Color(0xff8B8C9E),
            ),
          ),
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color(0xffFFFFFF),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: onPressedRemove,
                icon: const Icon(Icons.remove, color: Colors.white),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xff4C4F5E),
                ),
              ),
              const SizedBox(width: 20),
              IconButton(
                onPressed: onPressedAdd,
                icon: const Icon(Icons.add, color: Colors.white),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xff4C4F5E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}