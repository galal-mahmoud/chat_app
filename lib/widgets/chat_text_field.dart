import 'package:flutter/material.dart';

import '../constants.dart';

class ChatTextField extends StatelessWidget {
  const ChatTextField({
    super.key, required this.onSubmitted, required this.controller,
  });

  final Function(String) onSubmitted;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: TextField(
        controller: controller,
        onSubmitted: onSubmitted,
        cursorColor: kPrimaryColor,
        decoration: InputDecoration(
          hintText: 'Send Message',
            suffixIcon: Icon(Icons.send, color: kPrimaryColor,),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: kPrimaryColor,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: kPrimaryColor,
                )
            )
        ),
      ),
    );
  }
}
