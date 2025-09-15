import 'package:dummy_firebase/ui/posts/post_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../utils/utils.dart';
import '../../widgets/round_button.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String verificationId;
  const VerifyCodeScreen({super.key, required this.verificationId});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  @override
  Widget build(BuildContext context) {
    //controller
    TextEditingController otpController = TextEditingController();

    //firebase auth
    FirebaseAuth auth = FirebaseAuth.instance;

    //loading
    bool loading = false;

    return Scaffold(
      appBar: AppBar(title: Text('Verification')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 80),
            TextFormField(
              controller: otpController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(hintText: '6-digit code', labelText: 'Otp', prefixIcon: Icon(Icons.phone)),
            ),
            SizedBox(height: 50),
            RoundButton(
              title: 'verify',
              loading: loading,
              onpress: () async {
                setState(() {
                  loading = true;
                });

                //get token from firebase
                final credentials = PhoneAuthProvider.credential(
                  verificationId: widget.verificationId, //get from back page use widget
                  smsCode: otpController.text.toString(),
                );
                try {
                  await auth.signInWithCredential(credentials);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen()));
                } catch (e) {
                  setState(() {
                    loading = true;
                  });
                  Utils.toastMessage(e.toString());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
