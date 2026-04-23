import 'package:flutter/material.dart';

class Navigatoradd extends StatelessWidget {
  Navigatoradd({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Navigator', home: FirsPage());
  }
}

class FirsPage extends StatelessWidget {
  FirsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('gerst page')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SecondPage()),
            );
          },
          child: Text('Go ti second page'),
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second page')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TridPage()),
            );
          },
          child: Text('Go to Trird page'),
        ),
      ),
    );
  }
}

class TridPage extends StatelessWidget {
  TridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(' trird page')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          child: Text('Go ti first Page'),
        ),
      ),
    );
  }
}
