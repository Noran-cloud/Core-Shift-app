import 'package:flutter/material.dart';
import 'package:newcoreshift/textfield.dart';

void main(){
  runApp(
   MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Completeprofile(
    ),
   ),
  );
}

class Completeprofile extends StatefulWidget {
  const Completeprofile({super.key});

  @override
  State<Completeprofile> createState() => _CompleteprofileState();
}

class _CompleteprofileState extends State<Completeprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Column(
                    children: [
                      Image.asset('images/complete_profile.png'),
                      SizedBox(height: 20,),
                      Text('Let\'s complete your profile',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                  
                      ),),
                      Text(
                        'It will help us know more about you!',
                        style: TextStyle(
                          color: Colors.grey,
                  
                        ),
                      ),
                  
                      text_field('gender', Icon(Icons.person_2_outlined)),
                      text_field('Date of Birth', Icon(Icons.calendar_month_outlined)),
                      text_field('Your weight', Icon(Icons.scale_outlined)),
                      text_field('Yout height', Icon(Icons.arrow_downward_outlined)),
                  
                      SizedBox(
                        height: 20,
                      ),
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
                          child: Text("Next",
                          style: TextStyle(fontSize: 20.0),)
                          ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}