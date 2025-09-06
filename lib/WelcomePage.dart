import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Welcome(),
    ),
  );
}

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 22.0),
          child: Column(
            children: [
              Image.asset('images/welcome.png'),
              SizedBox(height: 10,),
              Text(
                'Welcome,Noran',
                 style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                 ),
              ),
              Text(
                'You are all set now, let\'s reach your\n             goals together with us',
                style: TextStyle(
                  color: Colors.grey,
                   fontSize: 17
                ),
              ),
          
              SizedBox(height: 200.0,),
          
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
                        child: Text("Go To Home",
                        style: TextStyle(fontSize: 20.0),)
                        ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}