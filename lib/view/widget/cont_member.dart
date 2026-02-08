import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContMember extends StatelessWidget {
  final String? name;
  final String? post;
  final String? image;
  final Function? function;

  const ContMember(
      {super.key, this.name, this.post, this.image, this.function});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          function!();
        },
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            width: 360,
            height: 58,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xFF980E2A)),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        backgroundImage: AssetImage(
                          image!,
                        ),
                        backgroundColor: Colors.white,
                        radius: 21,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          name!,
                          style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'f2,',
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          post!,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
