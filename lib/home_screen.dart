import 'package:bmi_calculator/constants.dart';
import 'package:bmi_calculator/result_screen.dart';
import 'package:flutter/material.dart';

// Represents the selected gender option
enum SelectedGender { male, female }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double height = 180;
  int age = 20;
  int weight = 60;
  double bmi = 0;
  SelectedGender? selectedGender;

  void calculateBMI() {
    double heightInMeter = height / 100;

    setState(() {
      bmi = weight / (heightInMeter * heightInMeter);
    });
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ResultScreen(bmi: bmi)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "BMI Calculator",
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GenderWidget(
                    genderIcon: Icons.male,
                    genderText: "Male",
                    isSelected: selectedGender == SelectedGender.male,
                    onTap: () {
                      setState(() {
                        selectedGender = SelectedGender.male;
                      });
                    },
                  ),
                  GenderWidget(
                    genderIcon: Icons.female,
                    genderText: "Female",
                    isSelected: selectedGender == SelectedGender.female,
                    onTap: () {
                      setState(() {
                        selectedGender = SelectedGender.female;
                      });
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20.0, left: 15, right: 15),
              child: Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: maleColour,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Text(
                        "Height",
                        style: TextStyle(
                          color: textColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 15.0),
                      child: Text(
                        "${height.round()}",
                        style: TextStyle(
                          color: textColor,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        thumbColor: Colors.pink,
                        activeTrackColor: textColor,
                        inactiveTrackColor: textColor.withOpacity(0.5),
                        overlayColor: textColor.withOpacity(0.2),
                        thumbShape: RoundSliderThumbShape(
                          enabledThumbRadius: 12,
                        ),
                        overlayShape: SliderComponentShape.noOverlay,
                      ),
                      child: Slider(
                        value: height,
                        min: 100,
                        max: 200,
                        onChanged: (newValue) {
                          setState(() {
                            height = newValue;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AgeWeightWidget(
                    name: 'Age',
                    num: age,
                    onIncrement: () {
                      setState(() {
                        age++;
                      });
                    },
                    onDecrement: () {
                      setState(() {
                        if (age > 1) {
                          age--;
                        }
                      });
                    },
                  ),
                  AgeWeightWidget(
                    name: 'Weight',
                    num: weight,
                    onIncrement: () {
                      setState(() {
                        weight++;
                      });
                    },
                    onDecrement: () {
                      setState(() {
                        if (weight > 1) {
                          weight--;
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: GestureDetector(
                onTap: calculateBMI,
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "Calculate BMI",
                      style: TextStyle(
                        color: textColor,
                        fontSize: 22,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class AgeWeightWidget extends StatelessWidget {
  const AgeWeightWidget({
    super.key,
    required this.name,
    required this.num,
    required this.onIncrement,
    required this.onDecrement,
  });

  final String name;
  final int num;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: 170,
      decoration: BoxDecoration(
        color: maleColour,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: TextStyle(
              color: textColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "$num",
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: onDecrement,
                child: CircleAvatar(
                  backgroundColor: blueColor,
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: darkBlueColour,
                    ),
                    child: Icon(Icons.remove, color: textColor),
                  ),
                ),
              ),
              SizedBox(width: 20),
              GestureDetector(
                onTap: onIncrement,
                child: CircleAvatar(
                  backgroundColor: blueColor,
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: darkBlueColour,
                    ),
                    child: Icon(Icons.add, color: textColor),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//Widget For Gender Selection

class GenderWidget extends StatefulWidget {
  const GenderWidget({
    super.key,
    required this.genderIcon,
    required this.genderText,
    required this.isSelected,
    required this.onTap,
  });

  final IconData genderIcon;
  final String genderText;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<GenderWidget> createState() => _GenderWidgetState();
}

class _GenderWidgetState extends State<GenderWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: 170,
        width: 170,
        decoration: BoxDecoration(
          color: widget.isSelected ? const Color(0xff062840) : maleColour,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.genderIcon, color: textColor, size: 100),
            Text(
              widget.genderText,
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
