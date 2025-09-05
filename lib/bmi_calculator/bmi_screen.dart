import 'package:bmi_calculator/bmi_calculator/bmi_input_field.dart';
import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  //const BmiScreen({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey();

  TextEditingController weightController = TextEditingController();

  TextEditingController heightController = TextEditingController();

  double bmiIndex = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
      ),
      body: Center(
          child: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BmiInputField(
                inputhint: "Enter Body weight (in kg)",
                errortodisplay: "Please enter a valid weight",
                inputController: weightController,
              ),
              const SizedBox(
                height: 20.0,
              ),
              BmiInputField(
                inputhint: "Enter Body height (in m)",
                errortodisplay: "Please enter a valid height",
                inputController: heightController,
              ),
              const SizedBox(
                height: 20.0,
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState != null &&
                      _formKey.currentState!.validate()) {
                    print("Weight: ${weightController.text}");
                    print("Height: ${heightController.text}");
                    double weigthInkg = double.parse(weightController.text);
                    double heightInMeters = double.parse(heightController.text);
                    bmiIndex = weigthInkg / (heightInMeters * heightInMeters);
                    setState(() {});
                  }
                },
                child: const Text("Calculate BMI"),
              ),
              Container(
                width: 200,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.lightGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 20.0),
                child: Text(
                  "Your BMI is: ${bmiIndex.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }
}
