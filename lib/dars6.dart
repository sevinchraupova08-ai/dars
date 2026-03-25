
import 'package:dars/dars.dart';
import 'package:dars/messages.dart';
import 'package:flutter/material.dart';

class Dars6 extends StatefulWidget {
  const Dars6({super.key});

  @override
  State<Dars6> createState() => _Dars6State();
}

class _Dars6State extends State<Dars6> {
  bool yoqiqmi = true;
  bool isChecked = false;
  int number = 1;
  String gender = "male";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Messages();
              },
            ),
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => Dars()),
            (route) => false,
          );
        },
      ),
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RadioGroup(
              onChanged: (value) {
                setState(() {
                  number = value!;
                });
              },
              groupValue: number,
              child: Column(
                children: [
                  Radio(
                    value: 2,
                    activeColor: Colors.red,
                    fillColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.red;
                      } else {
                        return Colors.green;
                      }
                    }),
                  ),
                ],
              ),
            ),
            RadioGroup(
              onChanged: (value) {
                setState(() {
                  number = value!;
                });
              },
              groupValue: number,
              child: Column(
                children: [
                  Radio(
                    value: 2,
                    activeColor: Colors.red,
                    fillColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.red;
                      } else {
                        return Colors.green;
                      }
                    }),
                  ),
                ],
              ),
            ),
            RadioGroup(
              onChanged: (value) {
                setState(() {
                  number = value!;
                });
              },
              groupValue: number,
              child: Column(
                children: [
                  Radio(
                    value: 2,
                    activeColor: Colors.red,
                    fillColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.red;
                      } else {
                        return Colors.green;
                      }
                    }),
                  ),
                ],
              ),
            ),
            DropdownButton(
              borderRadius: BorderRadius.circular(20),
              dropdownColor: Colors.red,
              underline: SizedBox(),
              items: [
                DropdownMenuItem(value: "male", child: Text("male")),
                DropdownMenuItem(value: "female", child: Text("female")),
              ],
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
