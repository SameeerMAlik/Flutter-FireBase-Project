import 'dart:async';

import 'package:dummy_firebase/ui/auth/login_screen.dart';
import 'package:dummy_firebase/ui/posts/post_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashServices {
  void isLogin(BuildContext context) async {

    final auth=FirebaseAuth.instance;//instance of firebase authentication

    final user=auth.currentUser;//check which user a=has cureently login to app

    debugPrint(user.toString());//only pring while debugging

    //if user has already login goto post screen
    if(user!=null){

      await Future.delayed(Duration(seconds: 3));
      Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen()));
    }
    else{

      await Future.delayed(Duration(seconds: 3));
      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
    }

  }
}
