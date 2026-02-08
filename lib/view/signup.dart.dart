import 'package:atast/view/get_started.dart';
import 'package:atast/view/login.dart';
import 'package:atast/view/ss/waitt.dart';
import 'package:atast/view/success.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SignUp extends StatefulWidget {
  @override
  _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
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
                              child: CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/5.png',
                                ),
                                backgroundColor: Colors.transparent,
                                radius: 70,
                              ),
                            ),
                            const SizedBox(
                              height: 15,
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
                              labelText: 'First Name',
                              prefixIcon: Icon(
                                Icons.person,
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
                              labelText: 'Last Name',
                              prefixIcon: Icon(
                                Icons.person,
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
                              labelText: 'Club',
                              suffixIcon: Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                              ),
                              prefixIcon: Icon(
                                Icons.people,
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
                              labelText: 'Post',
                              suffixIcon: Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                              ),
                              prefixIcon: Icon(
                                Icons.podcasts_outlined,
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
                              suffixIcon: Icon(
                                Icons.lock,
                                color: Colors.white,
                              ),
                              prefixIcon: Icon(
                                Icons.lock,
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
                            TextField(
                                decoration: InputDecoration(
                              labelText: 'Confirm Password',
                              suffixIcon: Icon(
                                Icons.lock,
                                color: Colors.white,
                              ),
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
                            Get.to(Waitt());
                          },
                          child: Container(
                            width: 240,
                            height: 30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white),
                            child: Center(
                              child: Text(
                                'SignUp',
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 14, right: 10, top: 5),
                              child: Text(
                                'Already have an account ? ',
                                style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    fontFamily: 'f3',
                                    color: Colors.white),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(Login());
                              },
                              child: Text(
                                "Login",
                                style: TextStyle(
                                    fontSize: 16,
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
