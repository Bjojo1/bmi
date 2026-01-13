import 'package:bmi_calculator_v2/constants.dart';
import 'package:bmi_calculator_v2/widgets/bottom_button.dart';
import 'package:bmi_calculator_v2/widgets/calculator_brain.dart';
import 'package:bmi_calculator_v2/widgets/reusable_card.dart';
import 'package:flutter/material.dart';

class ResultsPage extends StatelessWidget {
  final CalculatorBrain calculator;

  ResultsPage({super.key, required this.calculator}) {
    calculator.calculateBMI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('BMI CALCULTAOR')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: Padding(
            padding: const EdgeInsets.only(top: 45.0),
            child: Text('Your result', style: kTitleTextStyle),
          )),
          Expanded(
            flex: 5,
            child: ReusableCard(
              color: kActiveCardColour,
              child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  Text(calculator.getResult().toUpperCase(), style: kResultTextStyle),
                  Text(calculator.getBMI(), style: kBMITextStyle),
                  Text(
                    calculator.getInterpretation(),
                    style: kBodyTextStyle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          BottomButton(
            title: 'RE-CALCULATE',
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
