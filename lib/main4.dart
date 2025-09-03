import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Counter());
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<StatefulWidget> createState() {
    return new _CounterState();
  }
}

class _CounterState extends State<Counter> {
  // private class attribute
  int _count = 0;

  //member function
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
    const String appTitle = 'Flutter Layout Demo';
    return new MaterialApp(
      title: appTitle,
      home: new Scaffold(
        appBar: new AppBar(title: const Text(appTitle)),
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
                const SizedBox(height: 20),
                new ElevatedButton(
                  onPressed: this._decrement,
                  child: new Text("Decrement"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
