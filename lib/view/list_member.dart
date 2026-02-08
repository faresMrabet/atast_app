import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/cont_member.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class ListMember extends StatefulWidget {
  @override
  State<ListMember> createState() => _ListMemberState();
}

class _ListMemberState extends State<ListMember> {
  int _selectedIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Padding(
            padding: const EdgeInsets.only(left: 70.0),
            child: Text(
              'Member',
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 250.0),
                child: Text(
                  'board Member',
                  style: TextStyle(fontFamily: 'f4', color: Colors.white),
                ),
              ),
              ContMember(
                name: 'EYA_REJEB',
                post: '@president',
                image: 'assets/images/eya.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'RIMA_JERBI',
                post: '@vice_president',
                image: 'assets/images/rima.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'YOSSR_AMMAR',
                post: '@secretary_generale',
                image: 'assets/images/yossr.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'EMNA_MASRI',
                post: '@financial_manager',
                image: 'assets/images/emna.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'AHMED_BAYA',
                post: '@community_manager',
                image: 'assets/images/baya.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'DHAKER_KRIEAM',
                post: '@rh_manager',
                image: 'assets/images/dhaker.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FARES_MRABET',
                post: '@event_manager',
                image: 'assets/images/fares.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'GHOFRANE_BOUALLEGUE',
                post: '@sponsoring_manager',
                image: 'assets/images/ghof.jpg',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 300.0),
                child: Text(
                  ' Member',
                  style: TextStyle(fontFamily: 'f4', color: Colors.white),
                ),
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
              ContMember(
                name: 'FLEN_FOULEN',
                post: '@member',
                image: 'assets/images/member.png',
                function: () {
                  Get.to(EventAtast());
                },
              ),
            ],
          ),
        ));
  }
}
