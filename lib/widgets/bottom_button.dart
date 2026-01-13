import 'package:bmi_calculator_v2/constants.dart';
import 'package:flutter/material.dart';

class BottomButton extends StatelessWidget {

final String title;
final void Function()? onTap;

  const BottomButton({
    super.key,  required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: kBottomContainerColour,
        height: kBottomContainerHeight,
        margin: EdgeInsets.only(top: 10.0),
        padding: EdgeInsets.only(bottom: 20.0),
        child: Center(
          child: Text(title, style: kLargeButtonTextStyle),
        ),
      ),
    );
  }
}
