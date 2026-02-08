import 'package:atast/view/get_started.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/signup.dart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_text_form_field/flutter_text_form_field.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              Expanded(
                child: Container(
                    padding: const EdgeInsets.only(
                        left: 30, right: 30, bottom: 30, top: 2),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                      color: Colors.black,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 50),
                                child: CircleAvatar(
                                  backgroundImage: AssetImage(
                                    'assets/images/5.png',
                                  ),
                                  backgroundColor: Colors.transparent,
                                  radius: 80,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 130,
                            ),
                            TextField(
                                decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(
                                Icons.email,
                                color: Colors.white,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 14, horizontal: 20),
                            )),
                            const SizedBox(
                              height: 15,
                            ),
                            TextField(
                                decoration: InputDecoration(
                              labelText: 'Password',
                              suffixIcon: Icon(Icons.lock),
                              prefixIcon: Icon(
                                Icons.email,
                                color: Colors.white,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 14, horizontal: 20),
                            )),
                            const SizedBox(
                              height: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(GetStarted());
                              },
                              child: Container(
                                  alignment: Alignment.centerRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 1),
                                    child: const Text(
                                      "Forget Password ?",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'f3',
                                          fontSize: 16,
                                          color: Colors.white),
                                    ),
                                  )),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(HomeMember());
                          },
                          child: Container(
                            width: 270,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Center(
                                child: Text(
                                  'Login',
                                  style: TextStyle(fontSize: 22),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 24, right: 10),
                              child: Text(
                                'don' 't have an account ? ',
                                style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    fontFamily: 'f3',
                                    color: Colors.white),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(SignUp());
                              },
                              child: Text(
                                "Sign In",
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.green.shade200,
                                    fontFamily: 'f1'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
