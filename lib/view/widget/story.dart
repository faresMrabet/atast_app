import 'package:atast/view/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Story extends StatelessWidget {
  final String? fac;
  final String? image;

  const Story({super.key, this.fac,this.image});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Get.to(Login());
              },
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                    border: Border.all(width: 1.5, color: Colors.red)),
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage(image!),
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              fac!,
              style: TextStyle(
                  fontFamily: 'f4', color: Colors.white, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
