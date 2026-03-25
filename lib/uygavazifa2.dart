
import 'package:flutter/material.dart';

class Uygavazifa2 extends StatelessWidget {
  const Uygavazifa2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Column(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Align(alignment: Alignment.topRight),

                    InkWell(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?"),
                          Text("Sign Up", style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                    ),
                    SizedBox(height: 40),
                    Text("email"),
                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        hintText: "Loisbecket@gmail.com",
                        hintStyle: TextStyle(fontWeight: FontWeight.bold),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("password"),
                    TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        hintText: ".......",
                        hintStyle: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: 15),
                    InkWell(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 7.0,
                                  ),
                                  borderRadius: BorderRadius.circular(4.0),
                                ),
                              ),Text("Remember me"),
                            ],
                          ),
                          Text(
                            "Forget Password?",
                            style: TextStyle(color: Colors.blue),
                          ),
                          SizedBox(height: 50.0),
                        ],
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 54.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue, Colors.blue],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Log in",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Center(child: Text("Or")),
                    Divider(),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.0),
            
            SizedBox(height: 20.0),
            TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: BorderSide(color: Colors.red),
                ),
                hintText: "Continue with Facebook",
                hintStyle: TextStyle(fontWeight: FontWeight.bold),
                prefixIcon: Icon(Icons.facebook, color: Colors.blue),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }}

  