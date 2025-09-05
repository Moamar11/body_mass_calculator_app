import 'package:flutter/material.dart';

class BmiInputField extends StatelessWidget {
  String inputhint;
  String errortodisplay;
  TextEditingController inputController;

  BmiInputField(
      {super.key,
      required this.inputhint,
      required this.errortodisplay,
      required this.inputController});

  // const BmiInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: inputController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: inputhint,
        alignLabelWithHint: true,
        hintText: "e.g. 170",
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
          borderRadius: BorderRadius.circular(20.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.green, width: 2.0),
          borderRadius: BorderRadius.circular(20.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
          borderRadius: BorderRadius.circular(20.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
      validator: (String? input) {
        if (input != null && input.isNotEmpty) {
          return null;
        } else {
          return errortodisplay;
        }
      },
    );
  }
}
