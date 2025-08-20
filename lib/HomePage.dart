import 'package:bmi_calculator_ui/ResultScreen.dart';
import 'package:flutter/material.dart';
import 'constent.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int heightSlider = 120;
  int age = 30;
  int weight = 30;
  var bmi;
  Color maleColor = Color(0xff033e66);
  Color femaleColor = Color(0xff033e66);
  void CalculateBMI() {
    var heightinMeter = heightSlider / 100;
    bmi = weight / heightinMeter * heightinMeter;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Resultscreen(bmiResult: bmi.round()),
      ),
    );
    print(bmi.round());
  }

  void selectGender(bool gender) {
    if (gender) {
      setState(() {
        maleColor = blueColor;
        femaleColor = selectedColor;
      });
    } else {
      setState(() {
        femaleColor = blueColor;
        maleColor = selectedColor;
      });
    }
  }

  addSub(bool AgeAdd) {
    if (AgeAdd) {
      setState(() {
        age += 1;
      });
    } else {
      setState(() {
        age -= 1;
      });
    }
  }

  weightaddsub(bool weightAdd) {
    if (weightAdd) {
      setState(() {
        weight += 1;
      });
    } else {
      setState(() {
        weight -= 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("BMI Calculator", style: TextStyle(color: Colors.white)),
        backgroundColor: backgroundColor,
      ),
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          print("1");
                          selectGender(true);
                        });
                      },
                      child: ReuseableCard(
                        Colour: maleColor,
                        cardChild: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.male,
                                color: Colors.white,
                                size: 80,
                              ),
                            ),
                            Text("Male", style: textStyle),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          print("2");
                          selectGender(false);
                        });
                      },
                      child: ReuseableCard(
                        Colour: femaleColor,
                        cardChild: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.female,
                                color: Colors.white,
                                size: 80,
                              ),
                            ),
                            Text("Female", style: textStyle),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ReuseableCard(
                Colour: blueColor,
                cardChild: Column(
                  children: [
                    Text("Height", style: textStyle),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("$heightSlider cm", style: numbertextstyle),
                      ],
                    ),

                    Slider(
                      min: 120,
                      max: 220,
                      inactiveColor: Colors.purple,
                      activeColor: Colors.pink,
                      thumbColor: Colors.pink,

                      value: heightSlider.toDouble(),
                      onChanged: (double value) {
                        setState(() {
                          heightSlider = value.toInt();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReuseableCard(
                      Colour: blueColor,
                      cardChild: Column(
                        children: [
                          Column(
                            children: [
                              Text("Age", style: textStyle),
                              Text("$age", style: numbertextstyle),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              RoundButton(
                                onPressed: () {
                                  setState(() {
                                    addSub(true);
                                  });
                                },
                                icon: Icons.add,
                              ),
                              RoundButton(
                                onPressed: () {
                                  setState(() {
                                    addSub(false);
                                  });
                                },
                                icon: Icons.remove,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReuseableCard(
                      Colour: blueColor,
                      cardChild: Column(
                        children: [
                          Column(
                            children: [
                              Text("Weight", style: textStyle),
                              Text("$weight", style: numbertextstyle),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              RoundButton(
                                onPressed: () {
                                  setState(() {
                                    weightaddsub(true);
                                  });
                                },
                                icon: Icons.add,
                              ),
                              RoundButton(
                                onPressed: () {
                                  setState(() {
                                    weightaddsub(false);
                                  });
                                },
                                icon: Icons.remove,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                CalculateBMI();
              },
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.only(
                  top: 10,
                  bottom: 10,
                  left: 10,
                  right: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Center(
                  child: Text(
                    "Calculate",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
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

class ReuseableCard extends StatelessWidget {
  Color Colour;
  final Widget cardChild;
  ReuseableCard({required this.Colour, required this.cardChild});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: cardChild,
      margin: EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colour,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

//
class RoundButton extends StatelessWidget {
  const RoundButton({super.key, required this.icon, required this.onPressed});
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      child: Icon(icon, color: Colors.white),
      onPressed: onPressed,
      constraints: BoxConstraints(minWidth: 56.0, minHeight: 56.0),
      shape: CircleBorder(),
      fillColor: selectedColor,
    );
  }
}
