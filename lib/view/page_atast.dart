import 'package:atast/view/chat.dart';
import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/list_member.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class PageAtast extends StatefulWidget {
  @override
  State<PageAtast> createState() => _PageAtastState();
}

class _PageAtastState extends State<PageAtast> {
  int _selectedIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
            onPressed: () {
              Get.to(HomeMember());
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Stack(children: [
          Positioned(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 1000,
              decoration: BoxDecoration(
                color: Colors.black,
              ),
            ),
          ),
          Positioned(
            top: 20,
            child: Padding(
              padding: const EdgeInsets.only(left: 1),
              child: Image.asset(
                'assets/images/groupe.jpg',
                scale: 2,
              ),
            ),
          ),
          Positioned(
            left: 10,
            top: 200,
            child: Padding(
                padding: const EdgeInsets.only(left: 1),
                child: Row(
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white),
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/images/isit.png'),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 60.0, left: 15),
                          child: Text(
                            'ATAST CLUB ISITCOM',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontFamily: 'f4'),
                          ),
                        ),
                        Text(
                          '30 Member , 8 Bureau',
                          style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              fontFamily: 'f2'),
                        ),
                      ],
                    ),
                  ],
                )),
          ),
          Positioned(
            left: 12,
            top: 330,
            child: Column(
              children: [
                Cont(
                  atastname: 'ATAST_ISITCOM',
                  postname: '@Community_Manager',
                  image: 'assets/images/digitium.jpg',
                  number1: '35',
                  number2: '280',
                  function: () {
                    Get.to(EventAtast());
                  },
                ),
                Cont(
                  atastname: 'ATAST_ISITCOM',
                  postname: '@Community_Manager',
                  image: 'assets/images/cyber.jpg',
                  number1: '18',
                  number2: '199',
                  function: () {
                    Get.to(EventAtast());
                  },
                ),
              ],
            ),
          ),
        ]),
      ),
      bottomNavigationBar: MoltenBottomNavigationBar(
        barColor: Color(0xFF980E2A),
        domeCircleColor: Colors.black,
        selectedIndex: _selectedIndex,
        domeHeight: 25,
        onTabChange: (clickedIndex) {
          setState(() {
            _selectedIndex = clickedIndex;
          });
        },
        tabs: [
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(ListMember());
                },
                icon: Icon(Icons.group)),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(ListMember());
                },
                icon: ImageIcon(
                  AssetImage('assets/images/isit.png'),
                  size: 40,
                )),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(Chat());
                },
                icon: Icon(Icons.chat)),
            selectedColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
