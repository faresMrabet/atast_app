import 'package:flutter/material.dart';

class ChatPersonne extends StatelessWidget {
  final String? image;
  final String? post;
  final String? name;
  final String? hour;

  const ChatPersonne({super.key, this.image, this.hour, this.name, this.post});
  @override
  Widget build(BuildContext context) {
    return Column(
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
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Container(
                    width: 220,
                    height: 100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white54),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 70),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Text(
                              name!,
                              style: TextStyle(
                                  fontFamily: 'f2',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 11),
                            ),
                          ),
                          Text(
                            post!,
                            style: TextStyle(
                                fontWeight: FontWeight.w200, fontSize: 9),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      hour!,
                      style: TextStyle(
                          fontWeight: FontWeight.w400, color: Colors.white),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Text(
                      'Like ',
                      style: TextStyle(
                          fontWeight: FontWeight.w400, color: Colors.white),
                    ),
                  ],
                ),
              ],
            )
          ],
        )
      ],
    );
  }
}
