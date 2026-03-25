import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/user_provider.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final name = TextEditingController();
  final surname = TextEditingController();
  final email = TextEditingController();

  String? city;
  String? gender;

  List<String> cities = ["Toshkent", "Samarqand", "Buxoro"];
  List<String> genders = ["Erkak", "Ayol"];

  InputDecoration input(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xff1c1c1e),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Text(
              "Расскажите о себе",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: name,
              style: const TextStyle(color: Colors.white),
              decoration: input("Имя"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: surname,
              style: const TextStyle(color: Colors.white),
              decoration: input("Фамилия"),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              initialValue: city,
              dropdownColor: const Color(0xffffffff),
              decoration: input("Город проживания"),
              items: cities.map((e) {
                return DropdownMenuItem<String>(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) {
                setState(() {
                  city = v;
                });
              },
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              initialValue: gender,
              dropdownColor: const Color(0xffffffff),
              decoration: input("Пол"),
              items: genders.map((e) {
                return DropdownMenuItem<String>(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) {
                setState(() {
                  gender = v;
                });
              },
            ),

            const SizedBox(height: 10),

            TextField(
              controller: email,
              style: const TextStyle(color: Colors.white),
              decoration: input("Электронная почта"),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  context.read<UserProvider>().setUser(
                    name.text,
                    surname.text,
                    city ?? "",
                    gender ?? "",
                    email.text,
                  );
                },
                child: const Text("Продолжить →"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
