import 'package:bmi_app/constants.dart';
import 'package:flutter/material.dart';

class BmiCalculatorPage extends StatefulWidget {
  const BmiCalculatorPage({super.key});

  @override
  State<BmiCalculatorPage> createState() => _BmiCalculatorPageState();
}

class _BmiCalculatorPageState extends State<BmiCalculatorPage> {
  bool isMale = true;
  double height = 183;
  int weight = 75;
  int age = 35;
  double bmi = 0;

  double calculateBmi({required int weight, required double height}) {
    double heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  Color getBmiColor(double bmi) {
    if (bmi < 18.5) {
      return Colors.yellow;
    } else if (bmi < 24.9) {
      return Colors.green;
    } else if (bmi < 29.9) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kActiveTextColor,
        title: const Text('BMI Calculator'),
      ),
      backgroundColor: kBackgroundColor,
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            {
                              isMale = true;
                            }
                            var bmiValue = calculateBmi(
                              weight: weight,
                              height: height,
                            );
                            setState(() {
                              bmi = bmiValue;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: isMale
                                ? kSelectedTileBorderDecoration
                                : kTileBorderDecoration,
                            child: const Column(
                              children: [
                                Icon(
                                  Icons.male,
                                  size: 50,
                                  color: kActiveTextColor,
                                ),
                                Text(
                                  "Male",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: kActiveTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            {
                              isMale = false;
                            }
                            var bmiValue = calculateBmi(
                              weight: weight,
                              height: height,
                            );
                            setState(() {
                              bmi = bmiValue;
                            });
                          },
                          child: Container(
                            decoration: !isMale
                                ? kSelectedTileBorderDecoration
                                : kTileBorderDecoration,
                            padding: const EdgeInsets.all(20),
                            child: const Column(
                              children: [
                                Icon(
                                  Icons.female,
                                  size: 50,
                                  color: kActiveTextColor,
                                ),
                                Text(
                                  "Female",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: kActiveTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    decoration: kTileBorderDecoration,
                    child: Column(
                      children: [
                        const Text(
                          "Height",
                          style: const TextStyle(color: kActiveTextColor),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              height.toStringAsFixed(2),
                              style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold,
                                color: kActiveTextColor,
                              ),
                            ),
                            const Text(
                              "cm",
                              style: TextStyle(color: kActiveTextColor),
                            ),
                          ],
                        ),
                        Slider(
                          min: 80,
                          max: 200,
                          value: height,
                          onChanged: (value) {
                            {
                              height = value;
                            }
                            var bmiValue = calculateBmi(
                              weight: weight,
                              height: height,
                            );
                            setState(() {
                              bmi = bmiValue;
                            });
                          },
                          thumbColor: kButtonColor,
                          activeColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: kTileBorderDecoration,
                          child: Column(
                            children: [
                              Text(
                                "Weight",
                                style: TextStyle(color: kActiveTextColor),
                              ),
                              Text(
                                "$weight",
                                style: TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                  color: kActiveTextColor,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FloatingActionButton(
                                    elevation: 0,
                                    backgroundColor: kScaleButtonColor,
                                    shape: ShapeBorder.lerp(
                                      CircleBorder(),
                                      CircleBorder(),
                                      0.5,
                                    ),
                                    onPressed: () {
                                      {
                                        if (weight > 25) {
                                          weight--;
                                        }
                                      }
                                      var bmiValue = calculateBmi(
                                        weight: weight,
                                        height: height,
                                      );
                                      setState(() {
                                        bmi = bmiValue;
                                      });
                                    },
                                    child: Icon(Icons.remove),
                                  ),
                                  SizedBox(width: 20),
                                  FloatingActionButton(
                                    elevation: 0,
                                    backgroundColor: kScaleButtonColor,
                                    shape: ShapeBorder.lerp(
                                      CircleBorder(),
                                      CircleBorder(),
                                      0.5,
                                    ),
                                    onPressed: () {
                                      {
                                        if (weight < 250) {
                                          weight++;
                                        }
                                      }
                                      var bmiValue = calculateBmi(
                                        weight: weight,
                                        height: height,
                                      );
                                      setState(() {
                                        bmi = bmiValue;
                                      });
                                    },
                                    child: Icon(Icons.add),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Container(
                          decoration: kTileBorderDecoration,
                          child: Column(
                            children: [
                              Text(
                                "Age",
                                style: TextStyle(color: kActiveTextColor),
                              ),
                              Text(
                                "$age",
                                style: const TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                  color: kActiveTextColor,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FloatingActionButton(
                                    elevation: 0,
                                    backgroundColor: kScaleButtonColor,
                                    shape: ShapeBorder.lerp(
                                      CircleBorder(),
                                      CircleBorder(),
                                      0.5,
                                    ),
                                    onPressed: () {
                                      {
                                        if (age > 10) {
                                          age--;
                                        }
                                      }
                                      var bmiValue = calculateBmi(
                                        weight: weight,
                                        height: height,
                                      );
                                      setState(() {
                                        bmi = bmiValue;
                                      });
                                    },
                                    child: Icon(Icons.remove),
                                  ),
                                  const SizedBox(width: 10),
                                  FloatingActionButton(
                                    elevation: 0,
                                    backgroundColor: kScaleButtonColor,
                                    shape: ShapeBorder.lerp(
                                      CircleBorder(),
                                      CircleBorder(),
                                      0.5,
                                    ),
                                    onPressed: () {
                                      if (age < 120) {
                                        age++;
                                      }
                                      var bmiValue = calculateBmi(
                                        weight: weight,
                                        height: height,
                                      );
                                      setState(() {
                                        bmi = bmiValue;
                                      });
                                    },
                                    child: Icon(Icons.add),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              decoration: kTileBorderDecoration,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Your BMI", style: TextStyle(color: kActiveTextColor)),
                  Text(
                    bmi.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: getBmiColor(bmi),
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),

            // Add your BMI calculator UI components here
          ],
        ),
      ),
    );
  }
}
