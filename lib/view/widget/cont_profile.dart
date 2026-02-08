import 'package:flutter/material.dart';

class ContProfile extends StatelessWidget {
  final String? text;
  final String? text2;

  const ContProfile({super.key, this.text, this.text2});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 170.0),
            child: Text(
              text!,
              style: TextStyle(fontFamily: 'f2', color: Colors.white),
            ),
          ),
          Container(
            width: 220,
            height: 45,
            decoration: BoxDecoration(
                border: Border.all(width: 0.8, color: Color(0xFF980E2A)),
                borderRadius: BorderRadius.circular(10),
                color: Colors.black),
            child: Center(
                child: Text(
              text2!,
              style: TextStyle(color: Colors.white),
            )),
          )
        ],
      ),
    );
  }
}
