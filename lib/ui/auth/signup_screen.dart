import 'package:dummy_firebase/ui/auth/login_screen.dart';
import 'package:dummy_firebase/ui/posts/post_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:dummy_firebase/widgets/round_button.dart';
import 'package:email_validator/email_validator.dart';

import '../../utils/utils.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  //focusnodes to handle focus>>automatically move to next field after clicking on done button
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  //loading show while processing
  bool loading = false;

  //obscure text password
  bool obscureText = true;

  ///firebase authentication to store data..(email and password) on firebase.
  FirebaseAuth _auth = FirebaseAuth.instance;

  //global form key for validation like checktext field is empty or null
  final _formKey = GlobalKey<FormState>();

  //controllers
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  //dispose controllers
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  //function to signup
  void SignUp(){
    ///onpress it check whether email or passwword is empty or not
    if (_formKey.currentState!.validate()) {
      setState(() {
        loading = true;
      });
      _auth.createUserWithEmailAndPassword(
          email: emailController.text.toString(),
          password: passwordController.text.toString()).then((value){
        setState(() {
          loading = false;
        });
        Utils.toastMessage('${value.user!.email.toString()} created Successfully');
        Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen(),));
      }).catchError((error) {
        setState(() {
          loading = false;
        });
        Utils.toastMessage(error.toString());
      });
    }
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SignUp')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    focusNode: emailFocusNode,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: [AutofillHints.email], //auto give system emails hints

                    decoration: InputDecoration(hintText: 'abc@gmail.com', labelText: 'Email', prefixIcon: Icon(Icons.alternate_email_outlined)),

                    ///validate when email is empty
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Email cannot be empty';
                      }
                      ///validate when email is not valid or not in correct format
                      else if (EmailValidator.validate(value) == false) {
                        return 'Enter a valid email';
                      }
                    },
                    onFieldSubmitted: (value) {
                      Utils.moveToNextNode(context, emailFocusNode, passwordFocusNode);
                    },
                  ),

                  SizedBox(height: 10),
                  TextFormField(
                    focusNode:passwordFocusNode,
                    controller: passwordController,
                    obscureText: obscureText,
                    obscuringCharacter: '*',
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock_open_outlined),
                      suffixIcon: InkWell(
                        ///visble or not password
                        onTap: () {
                          obscureText = !obscureText;
                          setState(() {});
                        },
                        child: obscureText ? Icon(Icons.visibility_off_outlined) : Icon(Icons.visibility_outlined),
                      ),
                    ),

                    ///validate when password is empty
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'password cannot be empty';
                      }
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),
            RoundButton(
              loading: loading,
              title: 'SignUp',
              onpress: () {
                //call signup funtion for procrssing and save in fire base
              SignUp();
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already Have Account!"),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                  child: Text('Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
