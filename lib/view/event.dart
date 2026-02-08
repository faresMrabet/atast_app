import 'package:atast/view/home_member.dart';
import 'package:atast/view/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class EventAtast extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Get.to(HomeMember());
          },
          icon: Icon(Icons.arrow_back),
          color: Colors.white,
        ),
      ),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Image.asset(
            'assets/images/digitium.jpg',
            scale: 3,
          ),
          Row(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'DIGITIUM',
                      style: TextStyle(fontSize: 18, color: Colors.red),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text(
                      ' 9 Saturday ,13:30',
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Get.to(Login());
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 100, top: 8),
                  child: Container(
                    width: 120,
                    height: 40,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.red.shade900),
                    child: Center(
                      child: Text(
                        'Register',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 10,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15),
              child: Text(
                ' 🚀 Calling all student entrepreneurs! 🚀Are you a student with big dreams of starting your own business? 🚀✨ Are you looking for the guidance and inspiration to turn your ideas into reality?👩🏼‍💻✨📍 Look no further than DIGITIUM – your gateway to a successful business in the Digital Era!👩🏼‍💻 🚀 ✨🎤 Join us for a day filled with wisdom 💡 and insights 📝 from successful content creators, entrepreneurs, and marketing mavens who will share their stories, insights, and strategies for success. ❤🚀✨🌟 Get ready to be motivated, empowered, and armed with the tools and knowledge you need to succeed.Whether you'
                're passionate about technology, social impact, or traditional business models,✨DIGITIUM has something for everyone!✨📝 Save the date and join us:📆 -Saturday, March 9th.📍 -ISITCom hammem sousse.⏱ -13h:30📈👩🏼‍💻 Don'
                't miss this opportunity to connect with like-minded individuals, gain valuable knowledge, and be inspired to take the first step towards your entrepreneurial journey.',
                style: TextStyle(
                    fontSize: 12, color: Colors.white, fontFamily: 'f2'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
