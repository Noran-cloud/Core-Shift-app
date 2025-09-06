import 'package:flutter/material.dart';
import 'package:newcoreshift/on_boarding/EnterPage1.dart';

void main(){
  runApp(
   MaterialApp(
    debugShowCheckedModeBanner: false,
    home: StartPage(
    ),
   ),
  );
}

class StartPage extends StatefulWidget{
     StartPage ({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
    Color White = Colors.white;

    Color blue = const Color.fromARGB(232, 134, 142, 247);
    
    LinearGradient mix = LinearGradient(
        colors: [
          const Color.fromARGB(255, 181, 196, 247),
          const Color.fromARGB(255, 216, 157, 255),
        ],
        stops:[
            0.6,
            1.0,
          ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
    );
    bool pressed = false;

    @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
               decoration: BoxDecoration(
                 color: pressed? null:White,
                 gradient: pressed?mix:null
               ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: Column(
                      children: [
                        SizedBox(
                            height: 300.0,
                        ),
                        Text.rich(
                          TextSpan(
                            text: "Core",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 40.0,
                            ),
                            children: [
                              TextSpan(
                                text: "S",
                                style: TextStyle(
                                 color:  pressed? White:blue,
                                fontWeight:FontWeight.bold,
                                fontSize: 40.0,
                                )
                            ),
                             TextSpan(
                            text: "hift",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 40.0,
                            ),),
                            ]
                          ) ,
                        ),
                        Text(
                          "Everybody Can Train",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 109, 109, 109),
                            fontSize: 16.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 400.0,
                  ),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      pressed = !pressed;
                    });
                    if(!pressed){
                            Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) =>  Enterpage1()),
                                ); 
                              }
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pressed? White:blue,
                    foregroundColor: pressed? blue:White,
                    minimumSize: Size(420, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text("Get Started",
                  style: TextStyle(fontSize: 20.0),)
                  ),
                ],
              ),
            ),
          ),
        ),
        //backgroundColor: pressed? blue:White,
    );
    
  }
}