import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {

  String name = '';
  String surname = '';
  String city = '';
  String gender = '';
  String email = '';
  String salary = '';

  void setUser(
    String name,
    String surname,
    String city,
    String gender,
    String email,
  ){
    this.name = name;
    this.surname = surname;
    this.city = city;
    this.gender = gender;
    this.email = email;

    notifyListeners();
  }

  

}