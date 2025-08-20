import 'package:bmi_calculator_ui/constent.dart';
import 'package:flutter/material.dart';

class Resultscreen extends StatefulWidget {
  final int bmiResult;
  const Resultscreen({super.key, required this.bmiResult});

  @override
  State<Resultscreen> createState() => _ResultscreenState();
}

class _ResultscreenState extends State<Resultscreen> {
  var BmiColor = Colors.white;
  var BmiTxt = 'Normal';
  var BmiImage = 'normal';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Updateui();
  }

  void Updateui() {
    var bmi = widget.bmiResult;
    if (bmi < 18) {
      setState(() {
        BmiColor = Colors.lightBlue;
        BmiTxt = 'UnderWeight';
        BmiImage = 'underweight';
      });
    } else if (bmi >= 18 && bmi <= 25) {
      setState(() {
        BmiColor = Colors.lightGreen;
        BmiTxt = 'Normal';
        BmiImage = 'normal';
      });
    } else if (bmi > 26 && bmi <= 30) {
      setState(() {
        BmiColor = Colors.yellowAccent;
        BmiTxt = 'OverWeight';
        BmiImage = 'overweight';
      });
    } else if (bmi > 31 && bmi <= 35) {
      setState(() {
        BmiColor = Colors.orangeAccent;
        BmiTxt = 'Obese';
        BmiImage = 'obese';
      });
    } else if (bmi >= 36) {
      setState(() {
        BmiColor = Colors.red;
        BmiTxt = 'Extreme';
        BmiImage = 'extreme';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.grey,
        backgroundColor: Color(0xff033e66),
        title: Text('Result', style: TextStyle(color: Colors.white)),
      ),
      backgroundColor: const Color.fromARGB(255, 8, 1, 82),
      body: Column(
        children: [
          Container(
            width: width,
            height: 160,
            decoration: BoxDecoration(
              color: Color(0xff033e66),
              borderRadius: BorderRadius.circular(5),
            ),

            child: Column(
              children: [
                Text(
                  "Your BMI Value is",
                  style: textStyle.copyWith(fontSize: 30),
                ),
                Text("${widget.bmiResult}", style: textStyle),
                Text(
                  "$BmiTxt",
                  style: TextStyle(
                    fontSize: 33,
                    color: BmiColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Image.asset('images/${BmiImage}.png', height: height * 0.5),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 60,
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
                    "Calculate Again",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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
