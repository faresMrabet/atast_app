import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class Recharche extends StatefulWidget {
  @override
  State<Recharche> createState() => _RecharcheState();
  TextEditingController searchController = TextEditingController();
}

class _RecharcheState extends State<Recharche> {
  int _selectedIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Padding(
          padding: const EdgeInsets.only(left: 70.0),
          child: Text(
            'Search',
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
        child: TextField(
          decoration: InputDecoration(
            suffixIconColor: Color(0xFF980E2A),
            prefixIconColor: Color(0xFF980E2A),
            labelStyle: TextStyle(color: Color(0xFF980E2A)),
            prefixIcon: Icon(Icons.search),
            labelText: 'Search...',
            suffixIcon: IconButton(
              icon: Icon(Icons.clear),
              onPressed: () {},
            ),
          ),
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
                  Get.to(Recharche());
                },
                icon: Icon(Icons.search)),
            selectedColor: Colors.white,
          ),
          MoltenTab(
            icon: IconButton(
              onPressed: () {
                Get.to(Recharche());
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
