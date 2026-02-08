import 'package:atast/view/about.dart';
import 'package:atast/view/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class GetStarted extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 120),
              child: CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/4.png',
                ),
                backgroundColor: Colors.transparent,
                radius: 100,
              ),
            ),
          ),
          SizedBox(
            height: 200,
          ),
          GestureDetector(
            onTap: () {
              Get.to(About());
            },
            child: Container(
              width: 270,
              height: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15), color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Center(
                  child: Text(
                    'Get Started',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 20,
            ),
            child: Text(
              ' Tunisian Association For the Future',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Text(
              ' Of Sciences and Technology',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
          SizedBox(
            height: 45,
          ),
          Image.asset(
            'assets/images/atast.png',
            scale: 5,
          ),
        ],
      ),
    );
  }
}
