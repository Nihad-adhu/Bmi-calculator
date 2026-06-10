import 'package:bmi_calculator/constants.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  final double bmi;

  const ResultScreen({super.key, required this.bmi});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  var bmiColor = Colors.white;
  var bmiText = "Normal";
  var imagepath = "normal";
  String getResult() {
    if (widget.bmi < 18.5) {
      bmiColor = Colors.lightBlueAccent;
      bmiText = "Underweight";
      imagepath = "underweight";
    } else if (widget.bmi < 25) {
      bmiColor = Colors.green;
      bmiText = "Normal";
      imagepath = "normal";
    } else if (widget.bmi < 30) {
      bmiColor = Colors.yellow;
      bmiText = "Overweight";
      imagepath = "overweight";
    } else if (widget.bmi < 40) {
      bmiColor = Colors.orange;
      bmiText = "Obese";
      imagepath = "obese";
    } else {
      bmiColor = Colors.red;
      bmiText = "Extreme Obese";
      imagepath = "extreme";
    }
    return bmiText;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 80),
            child: Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(color: blueColor),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Your BMI Value",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    widget.bmi.toStringAsFixed(1),
                    style: TextStyle(
                      color: textColor,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    getResult(),
                    style: TextStyle(
                      color: bmiColor,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('asset/$imagepath.png'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              top: 10,
              bottom: 20,
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "Calculate again",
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
        ],
      ),
    );
  }
}
