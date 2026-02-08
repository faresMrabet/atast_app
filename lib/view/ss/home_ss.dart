import 'package:atast/view/drawer.dart';
import 'package:atast/view/event.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/recherche.dart';
import 'package:atast/view/save.dart';
import 'package:atast/view/ss/draweeer.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class HomeSS extends StatefulWidget {
  @override
  State<HomeSS> createState() => _HomeSSState();
}

class _HomeSSState extends State<HomeSS> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Center(
          child: Text(
            'Atastian',
            style: TextStyle(fontFamily: 'f4', color: Colors.white),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Image.asset(
              'assets/images/atast1.png',
              scale: 7,
            ),
          ),
        ],
      ),
      drawer: draweeer(),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Story(
                      fac: 'You',
                      image: 'assets/images/plus.png',
                    ),
                  ),
                  Story(
                    fac: 'FMS',
                    image: 'assets/images/fms.jpg',
                  ),
                  Story(
                    fac: 'TBS',
                    image: 'assets/images/tbs.jpg',
                  ),
                  Story(
                    fac: 'ISITCOM',
                    image: 'assets/images/isit.png',
                  ),
                  Story(
                    fac: 'ISSATSO',
                    image: 'assets/images/issat.jpg',
                  ),
                  Story(
                    fac: 'EPI',
                    image: 'assets/images/ep.jpg',
                  ),
                  Story(
                    fac: 'ISITCOM',
                    image: 'assets/images/isit.png',
                  ),
                ],
              ),
            ),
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
              atastname: 'ATAST_FMS',
              postname: '@Community_Manager',
              image: 'assets/images/bootcamp.jpg',
              number1: '18',
              number2: '199',
              function: () {
                Get.to(EventAtast());
              },
            ),
            Cont(
              atastname: 'ATAST_EPI',
              postname: '@Community_Manager',
              image: 'assets/images/epi.jpg',
              number1: '23',
              number2: '322',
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
                  Get.to(HomeSS());
                },
                icon: Icon(Icons.home)),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(Recharche());
                },
                icon: Icon(Icons.search)),
            selectedColor: Color(0xFF709CA7),
          ),
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(Save());
                },
                icon: Icon(Icons.add)),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
              onPressed: () {
                Get.to(Save());
              },
              icon: Icon(Icons.save),
            ),
            selectedColor: Color(0xFF709CA7),
          ),
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(PageAtast());
                },
                icon: ImageIcon(
                  AssetImage('assets/images/isit.png'),
                  size: 40,
                )),
            selectedColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
