import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/library_page.dart';
import '../pages/registration_page.dart';
import '../pages/high_page.dart';
import 'CustomSearchDelegate.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _indeceAtual = 0;
  String? _pesquisaAtual = "";


  @override
  Widget build(BuildContext context) {

    List<Widget> telas = [
      home_page( _pesquisaAtual!),
      high_page(),
      registration_page(),
      library_page(),


    ];

    return Scaffold(
      appBar: AppBar(
        iconTheme:  IconThemeData(
          color: Colors.purple,
          opacity: 1
        ),
        title:Image.asset(
            "imagens/youtube.png",
                width: 98,
                height: 22,
        ),
          actions: [
            IconButton(
                onPressed:(){
                  print("Ação: videocam");
                },
                icon: Icon(Icons.videocam)),
            IconButton(
                onPressed:() async{
                  String? res = await showSearch(
                      context: context,
                      delegate: CustomSearchDelegate());
                  setState(() {
                    _pesquisaAtual = res;
                  });
                },

                icon: Icon(Icons.search),

            ),
            IconButton(
                onPressed:(){
                  print("Ação: conta");
                },
                icon: Icon(Icons.account_circle)),
          ],
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: telas[_indeceAtual],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indeceAtual,
        onTap: (indice){
          setState(() {
            _indeceAtual = indice;
          });
        },
        type: BottomNavigationBarType.fixed,
        fixedColor: Colors.red,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label:"Home"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.whatshot),
                label:"Em alta"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.subscriptions),
                label:"Inscrições"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.folder),
                label:"Biblioteca"
            ),
          ]),
    );
  }
}
