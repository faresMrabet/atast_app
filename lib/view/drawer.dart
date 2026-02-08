import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/list_member.dart';
import 'package:atast/view/login.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/privacy.dart';
import 'package:atast/view/profile.dart';
import 'package:atast/view/ss/home_ss.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class draweer extends StatefulWidget {
  @override
  State<draweer> createState() => _draweerState();
}

class _draweerState extends State<draweer> {
  int _selectedIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Scaffold(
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
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xFF980E2A),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 40, bottom: 10),
                        child: CircleAvatar(
                          backgroundImage:
                              AssetImage('assets/images/member.png'),
                          radius: 30,
                          backgroundColor: Colors.white,
                        ),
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
                      GestureDetector(
                        onTap: () {
                          Get.to(Profile());
                        },
                        child: ListTile(
                            leading: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              'Profile',
                              style: TextStyle(
                                  fontFamily: 'f2',
                                  fontSize: 19,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400),
                            ),
                            hoverColor: Colors.grey),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(Privacy());
                        },
                        child: ListTile(
                            leading: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Icon(
                                Icons.privacy_tip,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              'Privacy policy',
                              style: TextStyle(
                                  fontFamily: 'f2',
                                  fontSize: 19,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400),
                            ),
                            hoverColor: Colors.grey),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to((HomeSS()));
                        },
                        child: ListTile(
                            leading: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Icon(
                                Icons.settings,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              'Setting',
                              style: TextStyle(
                                  fontFamily: 'f2',
                                  fontSize: 19,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400),
                            ),
                            hoverColor: Colors.grey),
                      ),
                      SizedBox(
                        height: 250,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 230.0),
                        child: Container(
                          width: 140,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Color(0xFF980E2A),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              Get.to(Login());
                            },
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'LogOut',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Icon(
                                  Icons.logout_rounded,
                                  color: Colors.white,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
