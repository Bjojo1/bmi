import 'package:bmi_calculator_v2/constants.dart';
import 'package:bmi_calculator_v2/widgets/round_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomWidget extends StatelessWidget {
  final void Function()? onMinusPressed;
  final void Function()? onPlusPressed;
  final String label;
  final String value;

  const CustomWidget({
    super.key,
    this.onMinusPressed,
    this.onPlusPressed,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: kLabelTextStyle),
        Text(value.toString(), style: kNumberTextStyle),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RoundIconButton(
              icon: FontAwesomeIcons.minus,
              onPressed: onMinusPressed,
            ),
            SizedBox(width: 10.0),
            RoundIconButton(
              icon: FontAwesomeIcons.plus,
              onPressed: onPlusPressed,
            ),
          ],
        ),
      ],
    );
  }
}
