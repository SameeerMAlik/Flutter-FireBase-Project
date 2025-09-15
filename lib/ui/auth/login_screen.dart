import 'package:dummy_firebase/ui/auth/login_with_phone_number.dart';
import 'package:dummy_firebase/ui/auth/signup_screen.dart';
import 'package:dummy_firebase/ui/posts/post_screen.dart';
import 'package:dummy_firebase/widgets/round_button.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utils/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //focusnodes to handle focus>>automatically move to next field after clicking on done button
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  //firebase authentication initialize for login from firebase
  FirebaseAuth _auth =FirebaseAuth.instance;
  //loading
  bool loading=false;
  //global form key for validation like checktext field is empty or null
  final _formKey=GlobalKey<FormState>();
  //controllers
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  //dispose controllers
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  //login function to login from firebase emails
  void login(){
    setState(() {
      loading=true;
    });
    _auth.signInWithEmailAndPassword(
        email: emailController.text.toString(),
        password: passwordController.text.toString())
        .then((value){
          setState(() {
            loading=false;
          });
          Utils.toastMessage('Login Successfully with account \n ${value.user!.email.toString()}');
          Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen(),));
    })
        .catchError((onError){
      setState(() {
        loading=false;
      });
          Utils.toastMessage(onError.toString());
    });

  }
  @override
  Widget build(BuildContext context) {

    return WillPopScope(///this will closeapp while tap on back button
        onWillPop: ()async{
          SystemNavigator.pop();
          return true;
        },
      child:
      Scaffold(

        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text('Login'),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                  key: _formKey,
                  child: Column(children: [
                TextFormField(
                  focusNode: emailFocusNode,
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: [AutofillHints.email],//auto give system emails hints


                  decoration: InputDecoration(

                    hintText: 'abc@gmail.com',
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.alternate_email_outlined),
                  ),
                ///validate when email is empty
                validator: (value) {
                  if(value!.isEmpty){
                    return 'Email cannot be empty';
                  }
                  ///validate when email is not valid or not in correct format
                  else if(EmailValidator.validate(value)==false){
                    return 'Enter a valid email';
                  }
                },
                  onFieldSubmitted: (value) {
                    Utils.moveToNextNode(context, emailFocusNode, passwordFocusNode);
                  },

                ),

                SizedBox(height: 10,),
                TextFormField(
                  focusNode: passwordFocusNode,
                  controller: passwordController,
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(

                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_open_sharp),

                  ),
                  ///validate when password is empty
                  validator: (value) {
                    if(value!.isEmpty){
                      return 'password cannot be empty';
                    }
                  },

                ),
              ],)),

              SizedBox(height: 30,),
              RoundButton(

                loading: loading,
                  title: 'Login',
                  onpress: (){
                    ///onpress it check whether email or passwword is empty or not
                    if(_formKey.currentState!.validate()){
                      login();
                    }
                  }
              ),
              Row(
                mainAxisAlignment:MainAxisAlignment.center,
                  children: [
                Text("Don't Have Account!"),
                TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen(),));
                }, child: Text('SignUp'))
              ],),

              SizedBox(height: 30,),

              OutlinedButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginWithPhoneNumber(),));
                  },
                child: Text('Login with Phone',style: TextStyle(fontSize: 20),),
                style: ButtonStyle(
                  fixedSize: WidgetStatePropertyAll(Size(MediaQuery.of(context).size.width * 0.8, MediaQuery.of(context).size.height * 0.005),) //responsive size

                ),


              )
            ],
          ),
        ),
      ),
    );
  }
}
