import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/Presentation/chosse_mode/page/mode.dart';
import 'package:spotify_clone/common/widget/button/btn.dart';
import 'package:spotify_clone/core/config/app/app_images.dart';
import 'package:spotify_clone/core/config/app/app_vect.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              vertical:40,
              horizontal: 40
            ),
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.none,
                image: AssetImage(
                   AppImage.intro
                  ))
            ),
          ),
          Container(
            color: const Color.fromARGB(255, 80, 79, 79).withOpacity(0.1),
          ),
           Padding(
             padding: const EdgeInsets.symmetric(
              vertical: 40,
              horizontal: 40,
             ),
             child: Column(
                children: [
                  SvgPicture.asset(
                    AppVect.logo
                  ),
                  Spacer(),
                  Text(
                   'Enjoy Thalapathy hits ',
                   style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: const Color.fromARGB(255, 255, 255, 255),
    
                   ),
                  ),
                  SizedBox(height: 21,),
                   Text(
                   '"Life is a circle. The one who is winning today might lose tomorrow, and the one who is losing today will win eventually.".',
                   style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: const Color.fromARGB(255, 255, 255, 255),
                   
                   ),
                   textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 21,),
                  Btn(onPressed: (){
                    Navigator.push(
                      context, 
                    MaterialPageRoute
                    (builder:(BuildContext)=> const Choose_mode()),
                    );
                  },
                  title: 'Get Started !!', 
                  height: 80),
                ],
              ),
           ),
        ],
      ),
    );
  }
}