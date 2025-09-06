import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:newcoreshift/Login.dart';
import 'package:newcoreshift/textfield.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Register(),
    ),
  );
}

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 6.0),
              child: Center(
                child: Column( 
                  children: [
                    Text(
                      "Hey there,",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "Create an Account",
                       style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 23,
                       ),
                    ),
                    SizedBox(height: 20.0,),
                  text_field('First Name', Icon(Icons.person_2_outlined)),
                  text_field('Last Name', Icon(Icons.person_2_outlined)),
                  text_field('Email', Icon(Icons.email_outlined)),
                  text_field('Password', Icon(Icons.lock_outline)),
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (value) => true),
                      Text(
                        'By continuing you accept our privacy policy and \n term of use'
                      ),
                    ],
                  ),
                  SizedBox(height: 140.0,),
        
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: ElevatedButton(onPressed: (){}, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(232, 134, 142, 247),
                        foregroundColor: Colors.white,
                        minimumSize: Size(420, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text("Register",
                      style: TextStyle(fontSize: 20.0),)
                      ),
                  ),
                  SizedBox(height: 20.0,),
                  Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: const Color.fromARGB(255, 143, 142, 142),
                            thickness: 1,
                            indent: 20,
                            endIndent: 20,
                          ),
                        ),
                        Text('Or',style: TextStyle(color: Colors.black,fontSize: 15.0),),
                        Expanded(
                          child: Divider(
                            color: const Color.fromARGB(255, 143, 142, 142),
                            thickness: 1,
                            endIndent: 20,
                            indent: 20,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25.0,
                    ),
                    Row( 
                      children: [
                        SizedBox(width: 150,),
                        Container(
                          padding: EdgeInsets.all(8), // optional, for spacing inside the container
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Image.asset(
                            'images/google.png',
                            height: 30,
                            width: 30,
                          ),
                        ),
                        SizedBox(width: 30,),
                        Container(
                          padding: EdgeInsets.all(8), // optional, for spacing inside the container
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Image.asset(
                            'images/facebook.png',
                            height: 30,
                            width: 30,
                          ),
                        ),
                          // Container(
                          //   width: 70,
                          //   height: 70,
                          //   decoration: BoxDecoration(
                          //     borderRadius: BorderRadius.circular(20),
                          //     color: Colors.white,
                          //     border: Border.all(color: Colors.grey),
                          //    // shape: BoxShape.rectangle
                          //   ),
                          //   child: Image.asset('images/google.png',fit: BoxFit.contain,),
                          // ),
                      ],
                    ), 
                    SizedBox(height: 20),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: RichText(text: 
                      TextSpan(
                        text:  'Already have an account? ',
                        style: TextStyle(color: Colors.black,fontSize: 15.0),
                        children: [ 
                          TextSpan(
                            text: 'Login',
                            style: TextStyle(color: const Color.fromARGB(255, 127, 99, 253),
                           fontSize: 17.0,
                           fontWeight:FontWeight.bold), 
                           recognizer: TapGestureRecognizer()
                           ..onTap = (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => LoginPage()),
                            );
                           }
                           ),
                        ],
                      )
                      ),
                    ),
                    // Row(
                    //   children: [
                    //     SizedBox(width: 120,),
                    //     Text(
                    //       'Already have an account?',
                    //       style: TextStyle(color: Colors.black,fontSize: 15.0)
                    //     ),
                    //     TextButton(onPressed: (){}, child: 
                    //      Text('Login',
                    //      style: TextStyle(color: const Color.fromARGB(255, 127, 99, 253),
                    //      fontSize: 17.0,
                    //      fontWeight:FontWeight.bold),
                    //      )
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}