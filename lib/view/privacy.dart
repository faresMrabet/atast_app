import 'package:atast/view/event.dart';
import 'package:atast/view/home_member.dart';
import 'package:atast/view/list_member.dart';
import 'package:atast/view/page_atast.dart';
import 'package:atast/view/ss/home_ss.dart';
import 'package:atast/view/widget/cont.dart';
import 'package:atast/view/widget/story.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

class Privacy extends StatefulWidget {
  @override
  State<Privacy> createState() => _PrivacyState();
}

class _PrivacyState extends State<Privacy> {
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
                child: Row(
                  children: [
                    SizedBox(
                      width: 100,
                    ),
                    Text(
                      'Privacy',
                      style: TextStyle(
                          fontFamily: 'f2',
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontSize: 24),
                    ),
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
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Text(
                    'We use Hotjar to better understand the needs of our users and to optimize the offering and experience on this website. Using Hotjar'
                    's technology, we get a better understanding of our users experiences (e.g. how much time users spend on which pages, which links they click, what they like and don'
                    't like, etc.) and this helps us tailor our offering based on our users feedback to align. Hotjar works with cookies and other technologies to collect data about the behavior of our users and their devices, in particular the IP address of the device (is only recorded and stored in anonymized form during your use of the website), screen size, device type (',
                    style: TextStyle(
                        color: Colors.white, fontFamily: 'f2', fontSize: 19),
                  ),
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
