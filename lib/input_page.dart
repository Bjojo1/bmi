import 'package:bmi_calculator_v2/constants.dart';
import 'package:bmi_calculator_v2/results_page.dart';
import 'package:bmi_calculator_v2/widgets/bottom_button.dart';
import 'package:bmi_calculator_v2/widgets/calculator_brain.dart';
import 'package:bmi_calculator_v2/widgets/custom_widget.dart';
import 'package:bmi_calculator_v2/widgets/icon_content.dart';
import 'package:bmi_calculator_v2/widgets/reusable_card.dart';
import 'package:bmi_calculator_v2/widgets/round_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

enum Gender { male, female }

class _InputPageState extends State<InputPage> {
  Gender? selectedGender;
  int weight = 60, age = 25;
  double height = 100.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BMI Calculator")),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: ReusableCard(
                            color: selectedGender == Gender.male
                                ? kActiveCardColour
                                : kInactiveCardColour,
                            child: IconContent(label: 'MALE', icon: Icons.male),
                            onTap: () {
                              setState(() {
                                selectedGender = Gender.male;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: ReusableCard(
                            color: selectedGender == Gender.female
                                ? kActiveCardColour
                                : kInactiveCardColour,
                            child: IconContent(
                              label: 'FEMALE',
                              icon: Icons.female,
                            ),
                            onTap: () {
                              setState(() {
                                selectedGender = Gender.female;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      color: kActiveCardColour,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('HEIGHT', style: kLabelTextStyle),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                height.toInt().toString(),
                                style: kNumberTextStyle,
                              ),
                              Text('cm', style: kLabelTextStyle),
                            ],
                          ),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              inactiveTrackColor: Color(0xFF8D8E98),
                              activeTrackColor: Color(0xFFEB1555),
                              thumbColor: Color(0xFFEB1555),
                              overlayColor: Color(0x29EB1555),
                            ),
                            child: Slider(
                              value: height,
                              min: 100.0,
                              max: 250.0,
                              onChanged: (value) =>
                                  setState(() => height = value),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: ReusableCard(
                            color: kActiveCardColour,
                            child: CustomWidget(
                              label: 'WEIGHT',
                              value: weight.toString(),
                              onMinusPressed: () => setState(() {
                                weight--;
                              }),
                              onPlusPressed: () => setState(() => weight++),
                            ),
                          ),
                        ),
                        Expanded(
                          child: ReusableCard(
                            color: kActiveCardColour,
                            child: CustomWidget(
                              label: 'AGE',
                              value: age.toString(),
                              onMinusPressed: () {
                                setState(() {
                                  age--;
                                });
                              },
                              onPlusPressed: () {
                                setState(() {
                                  age++;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomButton(
              title: 'CALCULATE',
              onTap: () {
                CalculatorBrain calculatorBrain = CalculatorBrain(
                  height: height.toInt(),
                  weight: weight,
                );
                
                Navigator.push(context, MaterialPageRoute(builder: (context) => ResultsPage(calculator: calculatorBrain)));
              },
            ),
          ],
        ),
      ),
    );
  }
}
