import 'package:atast/view/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class About extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Get.to(Login());
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 220, top: 8),
              child: Container(
                width: 110,
                height: 30,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.red.shade900),
                child: Center(
                  child: Text(
                    'Login',
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 15),
              child: CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/5.png',
                ),
                backgroundColor: Colors.transparent,
                radius: 100,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 10,
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15),
              child: Text(
                ' ATAST, l'
                'Association Tunisienne pour l'
                'Avenir des Sciences et Technologies, est un acteur majeur dans la promotion de l'
                'innovation et de l'
                'éducation scientifique en Tunisie. Fondée en 2007 par Hatem Slimane, l'
                'ATAST vise à inspirer et à soutenir les jeunes talents dans les domaines de la science et de la technologie. Avec deux catégories, junior (7 à 18 ans) et senior, l'
                'ATAST organise des activités éducatives, des ateliers et des événements pour stimuler la passion des jeunes pour les sciences. La catégorie senior comprend des clubs ATAST dans 24 universités, offrant aux étudiants la possibilité de s'
                'impliquer activement dans la communauté scientifique et technologique. Rejoignez-nous pour découvrir, apprendre et innover ensemble pour un avenir meilleur!',
                style: TextStyle(
                    fontSize: 14, color: Colors.white, fontFamily: 'f2'),
              ),
            ),
          ),
          SizedBox(
            height: 1,
          ),
          Image.asset(
            'assets/images/atast.png',
            scale: 2.5,
          ),
          // Padding(
          //   padding: const EdgeInsets.only(left: 15.0, right: 15),
          //   child: Text(
          //     ' ATAST, l'
          //     'Association Tunisienne pour l'
          //     'Avenir des Sciences et Technologies, est un acteur majeur dans la promotion de l'
          //     'innovation et de l'
          //     'éducation scientifique en Tunisie. Fondée en 2007 par Hatem Slimane, l'
          //     'ATAST vise à inspirer et à soutenir les jeunes talents dans les domaines de la science et de la technologie. Avec deux catégories, junior (7 à 18 ans) et senior, l'
          //     'ATAST organise des activités éducatives, des ateliers et des événements pour stimuler la passion des jeunes pour les sciences. La catégorie senior comprend des clubs ATAST dans 24 universités, offrant aux étudiants la possibilité de s'
          //     'impliquer activement dans la communauté scientifique et technologique. Rejoignez-nous pour découvrir, apprendre et innover ensemble pour un avenir meilleur!',
          //     style: TextStyle(
          //         fontSize: 14, color: Colors.white, fontFamily: 'f2'),
          //   ),
          // ),
          // Image.asset(
          //   'assets/images/hatem.png',
          //   scale: 2.5,
          // ),
        ],
      ),
    );
  }
}
