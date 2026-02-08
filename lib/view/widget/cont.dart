import 'package:atast/view/event.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Cont extends StatelessWidget {
  final String? atastname;
  final String? postname;
  final String? image;
  final String? number1;
  final String? number2;
  final Function? function;

  const Cont(
      {super.key,
      this.atastname,
      this.postname,
      this.image,
      this.number1,
      this.number2,
      this.function});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          function!();
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Container(
            width: 320,
            height: 278,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color(0xFF980E2A)),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/images/isit.png',
                        ),
                        backgroundColor: Colors.white,
                        radius: 20,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          atastname!,
                          style: TextStyle(color: Colors.black),
                        ),
                        Text(
                          postname!,
                          style: TextStyle(color: Colors.grey[200]),
                        ),
                      ],
                    ),
                  ],
                ),
                Image.asset(
                  image!,
                  scale: 3,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 280,
                    height: 38,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey.shade600),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.chat,
                            color: Colors.white,
                          ),
                        ),
                        Text(number1!, style: TextStyle(color: Colors.white)),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.heart_broken,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          number2!,
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(
                          width: 80,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.share,
                            color: Colors.white,
                          ),
                        ),
                        Icon(
                          Icons.save_rounded,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
