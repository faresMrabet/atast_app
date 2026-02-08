import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class Save extends StatefulWidget {
  @override
  State<Save> createState() => _SaveState();
}

class _SaveState extends State<Save> {
  int _selectedIndex = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Padding(
          padding: const EdgeInsets.only(left: 90.0),
          child: Text(
            'Saved',
            style: TextStyle(fontFamily: 'f4', color: Colors.white),
          ),
        ),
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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Cont(
                atastname: 'ATAST_ISITCOM',
                postname: '@Community_Manager',
                image: 'assets/images/digitium.jpg',
                number1: '35',
                number2: '280',
                function: () {
                  Get.to(EventAtast());
                },
              ),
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
                  Get.to(HomeMember());
                },
                icon: Icon(Icons.home)),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
                onPressed: () {
                  Get.to(Save());
                },
                icon: Icon(Icons.search)),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
              onPressed: () {
                Get.to(Save());
              },
              icon: Icon(Icons.save),
            ),
            selectedColor: Colors.white,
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
