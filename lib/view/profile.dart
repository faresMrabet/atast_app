import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/list_member.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/ss/home_ss.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/cont_profile.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class Profile extends StatefulWidget {
  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Positioned(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 800,
                decoration: BoxDecoration(
                  color: Colors.black,
                ),
              ),
            ),
            Positioned(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 170,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xFF980E2A),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 70,
                    ),
                    Text(
                      'FlenFolen',
                      style: TextStyle(
                          fontFamily: 'f2',
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                    Text(
                      'Member',
                      style: TextStyle(
                          fontFamily: 'f2',
                          fontWeight: FontWeight.w600,
                          color: Colors.grey),
                    )
                  ],
                ),
              ),
            ),
            Positioned(
              top: 200,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.black,
                ),
                child: Column(
                  children: [
                    ContProfile(
                      text: 'Name',
                      text2: 'FlenFolen',
                    ),
                    ContProfile(
                      text: 'Email',
                      text2: 'FlenFolen@gmail.com',
                    ),
                    ContProfile(
                      text: 'Phone',
                      text2: '25369587',
                    ),
                    ContProfile(
                      text: 'club',
                      text2: 'ATAST CLUB ISITCOM',
                    ),
                    ContProfile(
                      text: 'Post',
                      text2: 'Member',
                    ),
                    ContProfile(
                      text: 'Password',
                      text2: '**********',
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 80,
              left: 10,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.white),
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/member.png'),
                  foregroundColor: Colors.red,
                  radius: 60,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            IconButton(
                onPressed: () {
                  Get.to(HomeMember());
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                )),
          ],
        ));
  }
}
