import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: new Scaffold(
        appBar: new AppBar(title: const Text('String to UI Warmup')),
        body: const Center(child: WordDisplay()),
      ),
    );
  }
}

//stateful widget class 
class WordDisplay extends StatefulWidget {
  const WordDisplay({super.key});

  @override
  State<StatefulWidget> createState() {
    return new _WordDisplayState();
  }
}

// Word Display State
class _WordDisplayState extends State<WordDisplay> {
  String _word = "";

  void _onTextChanged(String newText) {
    setState(() {
      this._word = newText;
    });
  }

List<Widget> _buildCircles() {
  List<String> letters = _word.split('');

  Iterable<Widget> mappedWidgets = letters.map((e) {
    return new Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: Colors.blueAccent,
        shape: BoxShape.circle,
      ),
      child: Center(child: new Text(e)),
    );
  });
  return mappedWidgets.toList();
}

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        new TextField(
          onChanged: this._onTextChanged,
        ),
        const SizedBox(height: 30),
        new SingleChildScrollView(
          child: new Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _buildCircles();
          ),
        ),
        // Circle Widget
      ],
    );
  }
}