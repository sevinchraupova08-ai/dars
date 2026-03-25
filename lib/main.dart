import 'package:dars/features/home/repository/electronics_repository.dart';
import 'package:dars/features/onboarding/presentation/pages/api.dart';
import 'package:dars/features/onboarding/presentation/pages/api_uy_ishi.dart';
import 'package:dars/features/onboarding/presentation/pages/dropdown2.dart';
import 'package:dars/features/onboarding/presentation/pages/electronics_model.dart';
import 'package:dars/features/onboarding/presentation/pages/home_page.dart';
import 'package:dars/features/onboarding/presentation/pages/page1.dart';
import 'package:dars/features/onboarding/presentation/pages/tic_tac_toe.dart';
import 'package:dars/features/onboarding/presentation/provider/tic_tac_toe_provider.dart';
import 'package:dars/features/onboarding/presentation/provider/home_provider.dart';
import 'package:dars/features/onboarding/presentation/provider/counter_provider.dart';
import 'package:dars/features/onboarding/presentation/provider/user_provider.dart';


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:Api()
    );
  }
}
