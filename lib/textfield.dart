import 'package:flutter/material.dart';

Widget text_field (String hint, Icon preIcon){
  return  Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 15.0),
          child: TextField(
            obscureText: hint == 'Password'? true: false,
            decoration: InputDecoration(
              hintText: hint ,hintStyle: TextStyle(color: const Color.fromARGB(255, 134, 133, 133)),
              prefixIcon:preIcon,iconColor:const Color.fromARGB(255, 134, 133, 133) , //Icon(Icons.person,color: const Color.fromARGB(255, 134, 133, 133)),
              suffixIcon: hint == 'Password'? Icon(Icons.visibility_off_outlined,color: const Color.fromARGB(255, 134, 133, 133)) : null,
              filled: true,
              fillColor: const Color.fromARGB(255, 243, 241, 241),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        );
}


// Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 15.0),
//                     child: TextField(
//                       decoration: InputDecoration(
//                         hintText: 'Last Name',hintStyle: TextStyle(color: const Color.fromARGB(255, 134, 133, 133)),
//                         prefixIcon: Icon(Icons.person,color: const Color.fromARGB(255, 134, 133, 133)),
//                         filled: true,
//                         fillColor: const Color.fromARGB(255, 243, 241, 241),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(20),
//                           borderSide: BorderSide.none,
//                         ),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(20),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                     ),
//                   ),