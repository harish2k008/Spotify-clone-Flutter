import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/Presentation/auth/pages/signin.dart';
import 'package:spotify_clone/Presentation/auth/pages/signup.dart';
import 'package:spotify_clone/common/widget/app_bar.dart';
import 'package:spotify_clone/common/widget/button/btn.dart';
import 'package:spotify_clone/core/config/app/app_images.dart';

import 'package:spotify_clone/core/config/app/app_vect.dart';


class SignupSignin extends StatelessWidget {
  const SignupSignin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
          children: [
            AppBar_top(),
            Align(
              alignment: Alignment.bottomLeft,
              child: Image.asset(AppImage.sold),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 30,
              ),
              child: Align(
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppVect.logo,
                      height: 100,
                      width: 100,
                    ),
                    const SizedBox(height: 35,),
                    const Text('Enjoy Listening Music',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),),
                    const SizedBox(height: 20,),
                    const Text('Spotify provides instant access to millions of songs, podcasts, and audiobooks across multiple devices like phones, computers, and smart speakers.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 126, 126, 126)
                    ),
                    textAlign: TextAlign.center,),
                    const SizedBox(height: 30,),
                    Row(
                      children: [
                        Expanded( 
                           flex: 1,
                           child:Btn(onPressed: (){
                            Navigator.push(
                           context, 
                          MaterialPageRoute
                        (builder:(BuildContext)=> const Signup()),
                    );
                           }, title: "Register", height: 80)),
                           SizedBox(width: 20,),
                           Expanded(
                            flex: 1,
                             child: TextButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => const Signin()));
                             }, child: Text(
                              'Sign-In',
                              style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: const Color.fromARGB(255, 96, 96, 96),
                              ),
                             )),
                           )
                      ],
                  
                    ),
              
                  ],
                ),
              ),
            ),
           
          ],
      ),
    );
  }
}