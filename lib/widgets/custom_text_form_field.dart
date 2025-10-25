import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key, required this.text,required this.onChanged, this.hide,
  });

  final String text;
  final Function(String)? onChanged;
  final bool? hide;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: hide ?? false,
      validator: (data){
        if(data!.isEmpty){
          return 'Field is required';
        }
      },
      onChanged: onChanged,
      cursorColor: Colors.white,
      decoration: InputDecoration(
          hint: Text(
            text,
            style: TextStyle(
                color: Colors.white
            ),
          ),
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.white,
              )
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.white,
              )
          )
      ),
    );
  }
}
