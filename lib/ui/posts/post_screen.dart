import 'package:dummy_firebase/ui/auth/login_screen.dart';
import 'package:dummy_firebase/ui/posts/add_posts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../utils/utils.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {

  //firebase instanse
  FirebaseAuth auth =FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Posts'),
        actions: [
          IconButton(onPressed: (){
            auth.signOut()//signout current user
                .then((value){
                  Utils.toastMessage('Logout Successfully');
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
            })
                .catchError((onError){
                  Utils.toastMessage(onError.toString());
            });
          }, icon: Icon(Icons.logout_outlined))
        ],
      ),
    body:
      Column(
        children: [

        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => AddPostsScreen(),));

          },
        child: Icon(Icons.add),),
    );
  }
}
