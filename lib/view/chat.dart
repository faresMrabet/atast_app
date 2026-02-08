import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/widget/chat_personne.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/cont_member.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class Chat extends StatefulWidget {
  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Padding(
            padding: const EdgeInsets.only(left: 70.0),
            child: Text(
              'Chat',
              style: TextStyle(fontFamily: 'f4', color: Colors.white),
            ),
          ),
          leading: IconButton(
              onPressed: () {
                Get.to(PageAtast());
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Stack(
            children: [
              Positioned(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 950,
                  decoration: BoxDecoration(
                    color: Colors.black,
                  ),
                ),
              ),
              Positioned(
                top: 20,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 930,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Color(0xFF980E2A)),
                  child: Column(
                    children: [
                      ChatPersonne(
                          hour: '1 Hour ',
                          image: 'assets/images/baya.jpg',
                          name: 'AHMED BAYA',
                          post: '@Community_Manager'),
                      ChatPersonne(
                        hour: '2 Hour ',
                        image: 'assets/images/eya.jpg',
                        name: 'EYA_REJEB',
                        post: '@president',
                      ),
                      ChatPersonne(
                        hour: '4 Hour ',
                        image: 'assets/images/rima.jpg',
                        name: 'RIMA_JERBI',
                        post: '@vice_president',
                      ),
                      ChatPersonne(
                          hour: '8 Hour ',
                          image: 'assets/images/baya.jpg',
                          name: 'AHMED BAYA',
                          post: '@Community_Manager'),
                      ChatPersonne(
                        hour: '1 day ',
                        image: 'assets/images/eya.jpg',
                        name: 'EYA_REJEB',
                        post: '@president',
                      ),
                      ChatPersonne(
                        hour: '2 day ',
                        image: 'assets/images/rima.jpg',
                        name: 'RIMA_JERBI',
                        post: '@vice_president',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
