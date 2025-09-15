import 'package:flutter/material.dart';

///keep in mind this is stateless widget
class RoundButton extends StatelessWidget {
  String title;
  final VoidCallback onpress;
  final bool loading;
  RoundButton({super.key, required this.title, required this.onpress, this.loading = false});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onpress,
      child: loading ? CircularProgressIndicator(color: Colors.white) : Text(title, style: TextStyle(color: Colors.white, fontSize: 20)),
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        backgroundColor: Theme.of(context).primaryColor,
        fixedSize: Size(MediaQuery.of(context).size.width * 0.5, MediaQuery.of(context).size.height * 0.005), //responsive size
      ),
    );
  }
}
