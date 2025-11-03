import 'package:flutter/material.dart';
import '../widgets/gender_section_widget.dart';
import '../widgets/weight_and_age_widget.dart';
import 'result_screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int weight = 40;
  int age = 20;
  double height = 150;
  String selectedGender = 'male';

  double calculateBMI() {
    
    double heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1C2135),
      appBar: AppBar(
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
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: GenderSectionWidget(
                      image: 'assets/icons/male.png',
                      title: 'Male',
                      isSelected: selectedGender == 'male',
                      onTap: () {
                        setState(() {
                          selectedGender = 'male';
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: GenderSectionWidget(
                      image: 'assets/icons/female.png',
                      title: 'Female',
                      isSelected: selectedGender == 'female',
                      onTap: () {
                        setState(() {
                          selectedGender = 'female';
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        text: height.round().toString(),
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffFFFFFF),
                        ),
                        children: const [
                          TextSpan(
                            text: "cm",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      activeColor: const Color(0xffEB1555),
                      inactiveColor: const Color(0xff8B8C9E),
                      value: height,
                      onChanged: (value) {
                        setState(() {
                          height = value;
                        });
                      },
                      min: 20,
                      max: 220,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: WeightAndAgeWidget(
                      title: "Weight",
                      value: weight,
                      onPressedAdd: () {
                        setState(() {
                          if (weight < 250) weight++;
                        });
                      },
                      onPressedRemove: () {
                        setState(() {
                          if (weight > 5) weight--;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: WeightAndAgeWidget(
                      title: "Age",
                      value: age,
                      onPressedAdd: () {
                        setState(() {
                          if (age < 120) age++;
                        });
                      },
                      onPressedRemove: () {
                        setState(() {
                          if (age > 2) age--;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.all(16),
        child: MaterialButton(
          height: double.infinity,
          color: const Color(0xffEB1555),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onPressed: () {
            final bmi = calculateBMI();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ResultScreen(
                  bmi: bmi,
                  gender: selectedGender,
                  age: age,
                  weight: weight,
                  height: height,
                ),
              ),
            );
          },
          child: const Text(
            "Calculate",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
    );
  }
}