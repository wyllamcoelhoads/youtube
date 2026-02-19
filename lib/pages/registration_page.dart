import 'package:flutter/material.dart';

class registration_page extends StatefulWidget {
  const registration_page({super.key});

  @override
  State<registration_page> createState() => _registration_pageState();
}

class _registration_pageState extends State<registration_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Inscrições",
            style: TextStyle(
                fontSize: 23
            ),
          ),
        ),
        body: Center(
          child: Text("Inscrições!"),
        )
    );
  }
}
