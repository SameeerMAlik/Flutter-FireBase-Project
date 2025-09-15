import 'package:dummy_firebase/ui/auth/verify_code.dart';
import 'package:dummy_firebase/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../utils/utils.dart';


class LoginWithPhoneNumber extends StatefulWidget {
  const LoginWithPhoneNumber({super.key});

  @override
  State<LoginWithPhoneNumber> createState() => _LoginWithPhoneNumberState();
}

class _LoginWithPhoneNumberState extends State<LoginWithPhoneNumber> {
  @override
  Widget build(BuildContext context) {
    //controller
    TextEditingController phoneController=TextEditingController();

    //firebase auth
    FirebaseAuth auth=FirebaseAuth.instance;

    //loading
    bool loading=false;

    return Scaffold(
      appBar:AppBar(
        title: Text('Login with Phone'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 80,),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: '+923001234567',
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone),

              ),
            ),
            SizedBox(height: 50,),
            RoundButton(
                title: 'Submit',
                loading: loading,
                onpress: (){

                  setState(() {
                    loading=true;
                  });
              auth.verifyPhoneNumber(
                //phonenumber
                //+923001234567
                phoneNumber: phoneController.text.toString(),
                //verification completed is empty
                  verificationCompleted: (PhoneAuthCredential phoneAuthCredential){
                    setState(() {
                      loading=false;
                    });
                  },
                  //show exception
                  verificationFailed: (e){
                    setState(() {
                      loading=false;
                    });
                    Utils.toastMessage(e.toString());
                  },
//code sent throug verification id
              ////i need to run PS D:\flutter_projects\dummy_firebase\android> .\gradlew signingReport and get SHA then add in fingerprint firebase setting to connect with phone number
                  codeSent: (String verificationId, int? token){
                    setState(() {
                      loading=false;
                    });
                    Navigator.push(context,MaterialPageRoute(builder: (context) => VerifyCodeScreen(verificationId: verificationId,),));
                  },
                  //timeout exceptions like code is expire after  1 mint
                  codeAutoRetrievalTimeout: (e){
                    setState(() {
                      loading=false;
                    });
                    Utils.toastMessage(e.toString());

                  });
            }),

          ],
        ),
      ),
    );
  }
}
