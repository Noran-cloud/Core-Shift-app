import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Slider(),
    ),
  );
}

class Slider extends StatefulWidget {
  const Slider({super.key});

  @override
  State<Slider> createState() => _SliderState();
}

class _SliderState extends State<Slider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'What is your goal ?',
               style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
               ),
            ),
            Text(
              'It will help us to choose a best\n   program for you',
                style: TextStyle(
                  color: Colors.grey,
                ),
            ),
            SlideShow(),
          ],
        ),
      ),
    );
  }
}











class SlideShow extends StatefulWidget {
  @override
  _SlideShowState createState() => _SlideShowState();
}

class _SlideShowState extends State<SlideShow> {
  final PageController _controller = PageController();
  final List<String> images = [
    'images/goal_1.png',
    'images/goal_2.png',
    'images/goal_.png',
  ];

  final List<String> slideTexts = [
    'Improve Shape \n I have a low amount of body fat\nand want to build more muscles',
    'Lean & Tone \n "I\'m skinny fat" look thin but\n have no shape. I want to add learn\n muscle in the right way',
    'Lose a Fat\n I have over 20 lbs to lose. I want ti\n drop all this fat and gain muscle \nmass',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PageView.builder( 
        controller: _controller,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Column( 
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
          images[index],
          height: 200,
          fit: BoxFit.cover,
        ),
          SizedBox(height: 10),
        Text(
              slideTexts[index], // 🔹 Unique text for each slide
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
              ],
          );
        },
      ),
    );
  }
}
