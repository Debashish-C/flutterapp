import 'package:flutter/material.dart';

class ExpandedFlexibleTest extends StatelessWidget {
  const ExpandedFlexibleTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
        
        Row(
          children: [
            Expanded(child: Container(
              color: Colors.redAccent,
              height: 20.0,
              child: Text('Hiiiii'),
            )),
            Flexible(child: Container(
              color: Colors.yellow,
              height: 20.0,
              child: Text('hello'),
            ))
          ],
        ),
        Divider(),
        Row(
          children: [
             Flexible(child: Container(
              color: Colors.yellow,
              height: 20.0,
              child: Text('hello'),
            )),
            Expanded(child: Container(
              color: Colors.redAccent,
              height: 20.0,
              child: Text('Hiiiii'),
            )),
           
          ],
        )
        ],
      ),
    );
  }
}