import 'package:flutter/material.dart';
import 'package:newcoreshift/Register.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Enterpage1(),
    ),
  );
}

class Enterpage1 extends StatefulWidget {
  Enterpage1({super.key});

  @override
  State<Enterpage1> createState() => _EnterPage1State();
}

class _EnterPage1State extends State<Enterpage1> {

 List<String> img = ["images/on_1.png","images/on_2.png","images/on_3.png","images/on_4.png"];
 List<String> title = ["Track Your Goal","Get Burn","Eat Well","Improve Sleep\nQuality"];
 List<String> subtitle = ["Don't worry if you have trouble determining your goals,\nWe can help you determine your goals and track your\ngoals",
"Let's keep burning,to achieve your goals,it hurts only \ntemporarily, if you give up now you will be in pain forever",
"Let's start a healthy lifestyle with us, we can determine \nyour diet every day. healthy eating is fun",
"Improve the quality of your sleep with us, good quality \nsleep can bring a good mood in the morning"];

int idx = 0;
int cnt = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // body: Stack(
      //   children:[ 
      //     ClipPath(
      //     clipper: TopCurveClipper(),
      //     child: Container(
      //       height: MediaQuery.of(context).size.height * 0.6,
      //       width: double.infinity,
      //       decoration: const BoxDecoration(
      //         color: Color.fromARGB(255, 166, 194, 255),
      //       ),
      //       child: Image.asset('images/png3.png',),
      //     ),
      //   ),

      //   Positioned(
      //     top: MediaQuery.of(context).size.height*0.50, 
      //     child: Column(
      //       children: [
      //         Text(
      //           "Track Your Goal",
      //           style: TextStyle(
      //             fontSize: 28,
      //             color: Colors.black,
      //             fontWeight: FontWeight.bold,
      //           ),
      //         ),
      //         Padding(
      //           padding: const EdgeInsets.only(left: 3.0),
      //           child: Text(
      //             "Don't worry if you have trouble determining your goals,\n"
      //             "We can help you determine your goals and track your\n"
      //             "goals",
      //             style: TextStyle(
      //               color: const Color.fromARGB(255, 109, 108, 108),
      //               fontSize: 17,
                
      //             ),
      //           ),
      //         ),
      //       ],
      //     )
      //   ),
      //   ]
      // ),


      body: Column( mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Image.asset(img[idx]),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align( alignment: Alignment.topLeft,
              child: Text(
                    title[idx],
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            ),
          ),
              Text(
                  subtitle[idx],
                  style: TextStyle(
                    color: const Color.fromARGB(255, 109, 108, 108),
                    fontSize: 17,
                
                  ),
              ),
],
          ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(alignment: Alignment.bottomRight,
                  child: FloatingActionButton(onPressed: (){
                    setState(() {
                      cnt++;
                      idx++;
                    });
                    idx == 4? 
                    Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>  Register()),
                        ):null;
                 },
                  backgroundColor: Color.fromARGB(255, 166, 194, 255),
                  shape: CircleBorder(),
                  child: Icon(Icons.arrow_forward_ios_rounded,color: Colors.white,),
                  ),
                ),
              )
        ],
      )
    );
  }
}

// class TopCurveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();

//     // Start at top-left corner
//     path.lineTo(0, size.height * 0.65);

//     // Curve to top-right
//     path.quadraticBezierTo(
//       size.width / 2,
//       size.height*0.99,
//       size.width,
//       size.height * 0.45,
//     );

//     // Line to top-right corner
//     path.lineTo(size.width, 0);

//     // Close the path
//     path.close();

//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
