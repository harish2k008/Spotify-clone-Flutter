import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/Presentation/auth/pages/signup_signin.dart';
import 'package:spotify_clone/Presentation/chosse_mode/bloc/theme_cubic.dart';

import 'package:spotify_clone/common/widget/button/btn.dart';
import 'package:spotify_clone/core/config/app/app_images.dart';
import 'package:spotify_clone/core/config/app/app_vect.dart';

class Choose_mode extends StatelessWidget {
  const Choose_mode({super.key});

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
                   AppImage.choose
                  ))
            ),
          ),
          Container(
            color: const Color.fromARGB(255, 80, 79, 79).withOpacity(0.1),
          ),
           Padding(
             padding: const EdgeInsets.symmetric(
              vertical: 5,
              horizontal:5,
             ),
             child: Column(
                children: [
                  SvgPicture.asset(
                    AppVect.logo
                  ),
                  Spacer(),
                  Text(
                   'Choose your mode ',
                   style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: const Color.fromARGB(255, 0, 0, 0),
          
                   ),
                  ),
                  SizedBox(height:20,),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                      Column(
                        children: [
                          GestureDetector(
                            onTap: (){
                              context.read<Themebloc>().updatetheme(ThemeMode.light);
                            },
                            child: ClipOval(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 2,
                                  sigmaY: 2
                                ),
                                child: Container(
                                  height: 70,
                                  width: 70,
                                  decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  AppVect.sun,
                                  fit: BoxFit.none,
                                ),  
                                ),
                              ),
                            ),
                          ),
                      SizedBox(height: 15,),
                      Text('Light Mode',
                      style:TextStyle(
                        color: const Color.fromARGB(255, 135, 135, 135),
                        fontSize: 15,
                        fontWeight:FontWeight.w400,
                        )
                      ),
                        ],
                      ),
                  
                      SizedBox(width: 40,),
                       Column(
                         children: [
                           GestureDetector(
                            onTap: (){
                              context.read<Themebloc>().updatetheme(ThemeMode.dark);
                            },
                             child: ClipOval(
                               child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 2,sigmaY: 2),
                                 child: Container(
                                  height: 70,
                                  width: 70,
                                  decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  shape: BoxShape.circle
                                ),
                               child: SvgPicture.asset(AppVect.moon,fit: BoxFit.none,),                                 
                             ),
                               ),
                             ),
                           ),
                      SizedBox(height: 15,),
                      Text('Dark Mode',
                      style:TextStyle(
                        color: const Color.fromARGB(255, 107, 107, 107),
                        fontSize: 15,
                        fontWeight:FontWeight.w400,
                        )
                      ),
                         ],
                       ),
                     ],
                   ),
                  const SizedBox(height: 30,),
                  Btn(onPressed: (){
                    Navigator.push(
                      context, 
                    MaterialPageRoute
                    (builder:(BuildContext)=> const SignupSignin()),
                    );
                  },
                  title: 'Continue', 
                  height: 80),
                ],
              ),
           ),
        ],
      ),
    );
  }
}
