import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Tasbih(),
));

class Tasbih extends StatefulWidget {
  @override
  _TasbihState createState() => _TasbihState();
}

class _TasbihState extends State<Tasbih> {
  int count = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('তাসবিহ', style: TextStyle(color: Colors.white, fontSize: 30)),
            SizedBox(height: 40),
            Text('$count', style: TextStyle(color: Colors.greenAccent, fontSize: 80)),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => setState(() => count++),
              child: Text('+', style: TextStyle(fontSize: 40)),
              style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                padding: EdgeInsets.all(30),
                backgroundColor: Colors.green,
              ),
            ),
            TextButton(
              onPressed: () => setState(() => count = 0),
              child: Text('Reset', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
