import 'package:flutter/material.dart';

class OptionsButton extends StatelessWidget {
  const OptionsButton(this.option, this.onPressedFunction, {super.key});

  final String option;

  final void Function() onPressedFunction;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressedFunction,
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Color.fromARGB(80, 0, 0, 255),
        elevation: 2,
        // minimumSize: Size(350, 40),
        // maximumSize: Size(350, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(40),
        ),
      ),
      child: Text(option, textAlign: TextAlign.center),
    );
  }
}
