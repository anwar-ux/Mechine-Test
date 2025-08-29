// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class TextFiled extends StatelessWidget {
  TextEditingController controller;
  String title;
   bool readOnly;
   Widget ? suffixIcon;
   String? Function(String?)? validator;
   bool obscureText;
  TextFiled({super.key, required this.controller, required this.title ,  this.readOnly = false, this.suffixIcon, this.obscureText = false, this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly:readOnly ,
      obscureText: obscureText,
      validator:validator ,
      decoration: InputDecoration(
        label: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(title,style: TextStyle(color: Color(0xFF112B64),fontSize: 18),),
        ),
        suffixIcon: suffixIcon,
        floatingLabelBehavior: FloatingLabelBehavior.always,
         floatingLabelAlignment: FloatingLabelAlignment.start,
        labelStyle: TextStyle(
          color: Color(0xFF112B64),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF112B64), width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF112B64), width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color:Color(0xFF112B64), width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF112B64), width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      
    );
  }
}
