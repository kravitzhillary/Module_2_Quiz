//90048816
//08-30-2025

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

//-----the Stateless Widget-----//
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //const String title1 = 'Hillary Kravitz';
    //const String title2 = 'Student';
    //const String title3 = '816hkravitz@student.angelina.edu';
    return new MaterialApp(
      title: 'Module 2 Quiz',
      home: new Scaffold(
        appBar: new AppBar(title: const Text('Module 2 Quiz')),
        body: const Center(child: PicAnd3Texts()),
      ),
    );
  }
}

class PicAnd3Texts extends StatelessWidget {
  final String imageLink = 'https://imgur.com/a/vsSgsMt';
  const PicAnd3Texts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        CircleAvatar(radius: 100, backgroundImage: NetworkImage(imageLink)),
        Text('Hillary Kravitz'),
        SizedBox(height: 20), //vertical spacing
        Text('Angelina College Student'),
        SizedBox(height: 20), //vertical spacing
        Text('816hkravitz@student.angelina.edu'),
        SizedBox(height: 20),
        FollowerCount(),
      ],
    );
  }
}

//-----The stateful widget-----//
class FollowerCount extends StatefulWidget {
  const FollowerCount({super.key});

  //-----what happens when the stateful widget is somehow modified?-----//
  @override
  State<FollowerCount> createState() {
    return new _FollowerCountState();
  }
}

class _FollowerCountState extends State<FollowerCount> {
  // The 'State' objects holds the mutable data
  int _followCount = 0;

  void _increment() {
    setState(() {
      this._followCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Text('Current Followers: '),
        Text('$_followCount'),
        const SizedBox(height: 15),
        ElevatedButton(
          onPressed: _increment,
          child: const Text('Click to Follow!'),
        ),
      ],
    );
  }
}
