import 'package:atast/view/about.dart';
import 'package:atast/view/login.dart';
import 'package:atast/view/ss/home_ss.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Waitt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 15),
              child: CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/5.png',
                ),
                backgroundColor: Colors.transparent,
                radius: 60,
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 1),
              child: CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/succ.png',
                ),
                backgroundColor: Colors.transparent,
                radius: 130,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 10,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 35.0, right: 35),
              child: Text(
                'Congratulations! Your sign-up was Waittful. Your account is pending approval by Ms hatem slimane. You will be notified once your account is activated. Thank you for your patience.',
                style: TextStyle(
                    fontSize: 18, color: Colors.white, fontFamily: 'f2'),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(HomeSS());
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 50, top: 30),
                  child: Container(
                    width: 110,
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.red.shade900),
                    child: Center(
                      child: Text(
                        'Login',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.to(About());
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 70, top: 30),
                  child: Container(
                    width: 110,
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.red.shade900),
                    child: Center(
                      child: Text(
                        'About Us',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
