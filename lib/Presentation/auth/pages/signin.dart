import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/Presentation/auth/pages/signup.dart';
import 'package:spotify_clone/common/widget/app_bar.dart';
import 'package:spotify_clone/common/widget/button/btn.dart';
import 'package:spotify_clone/core/config/app/app_vect.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      bottomNavigationBar: signup(context),
      appBar: AppBar_top(
        title: SvgPicture.asset(AppVect.logo,
        height: 60,
        width: 60,),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 60,
          horizontal: 60
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _register(),
            SizedBox(height: 22,),
            _fullname(),
            SizedBox(height: 22,),
            _pass(),
            SizedBox(height: 30,),
            Btn(onPressed: (){

            }, title: 'Sign-In', height: 80)
          ],
        ),
      ),
    );
  }

  Widget _register(){
     return const Text(
      'Sign-In',
      style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.w800,
      ),
      textAlign: TextAlign.center,
     );
  }

  Widget _fullname(){
    return TextField(
      decoration: InputDecoration(
        hint: Text('Full name or email')
      ),
    );
  }
  
  Widget _pass(){
    return 
      TextField(
        obscureText: true,
  decoration: InputDecoration(
    hintText: "Password",
  ),
);
  }


  Widget signup(BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(left: 140,bottom: 50),
      child: Row(
        children: [
          Text('Not a Member then',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey
          ),
          textAlign: TextAlign.center,
          ),
          TextButton(onPressed: (){
             Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => const Signup()));
          }, child: Text('Create a account'))
        ],
      ),
    );
  }
}