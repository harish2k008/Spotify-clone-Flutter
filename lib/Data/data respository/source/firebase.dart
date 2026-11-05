import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify_clone/Data/models/auth/create_user.dart';

abstract class Firebase {
   Future<void> signup(CreateUser Create);
   Future<void> signin();
}

class base extends Firebase{
  @override
  Future<void> signin() {
    // TODO: implement signin
    throw UnimplementedError();
  }

  @override
  Future<void> signup(CreateUser Create) async{
    try{
       await FirebaseAuth.instance.createUserWithEmailAndPassword(email: Create.email, password: Create.password)
    }on FirebaseAuthException 
  }

}