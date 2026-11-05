import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_clone/Presentation/intro/pages/get_started.dart';
import 'package:spotify_clone/core/config/app/app_vect.dart';


class Splashpage extends StatefulWidget {
  const Splashpage({super.key});

  @override
  State<Splashpage> createState() => _SplashpageState();
}



class _SplashpageState extends State<Splashpage> {

@override
void initState(){
  super.initState();
  redirect();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
      child: SvgPicture.asset(
        AppVect.logo
      ),
      ),
    );
  }
    Future <void> redirect() async{
        await Future.delayed(const Duration(seconds: 2));
        Navigator.push(
          context, 
          MaterialPageRoute(builder: (BuildContext)=> const GetStarted()));
    }
  }
