import 'package:flutter/material.dart';

class high_page extends StatefulWidget {
  const high_page({super.key});

  @override
  State<high_page> createState() => _high_pageState();
}

class _high_pageState extends State<high_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Em alta",
            style: TextStyle(
                fontSize: 23
            ),
          ),
        ),
        body: Center(
          child: Text("Em alta!"),
        )
    );
  }
}
