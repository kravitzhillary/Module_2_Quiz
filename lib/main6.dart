import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: new Scaffold(
        appBar: new AppBar(title: const Text('Binary Counter Proj')),
        body: const Center(child: BinaryCounterApp()),
      ),
    );
  }
}

class BinaryCounterApp extends StatefulWidget {
  const BinaryCounterApp({super.key})

  @override
  State<StatefulWidget> createState() {
    return new _BinaryCounterState();
  }
}

class _BinaryCounterState extends State<BinaryCounterApp> {
  int _count = 0;

  void _increment() {
    setState(() {
      this._count++;
    });
  }

  void _decrement() {
    setState(() {
      if (this._count > 0) this._count -= 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Binary Counter Demo';
    return new MaterialApp(
      title: appTitle,
      home: new Scaffold(
        appBar: new AppBar(
          title: const Text(appTitle)),
        body: Center(
          child: new Container(
            child: new Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                new Text("Count $_count"),
                const SizedBox(height: 20),
                new ElevatedButton(
                  onPressed: this._increment,
                  child: new Text("Increment"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
