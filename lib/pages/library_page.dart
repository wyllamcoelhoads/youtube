import 'package:flutter/material.dart';

class library_page extends StatefulWidget {
  const library_page({super.key});

  @override
  State<library_page> createState() => _library_pageState();
}

class _library_pageState extends State<library_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Biblioteca",
            style: TextStyle(
                fontSize: 23
            ),
          ),
        ),
        body: Center(
          child: Text("Biblioteca!"),
        )
    );
  }
}
