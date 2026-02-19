import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CustomSearchDelegate extends SearchDelegate<String>{
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
          onPressed: (){
            query = "";
          },
          icon: Icon(Icons.clear))
    ];
    throw UnimplementedError();
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
          onPressed: ()=> close(context, "null"),
          icon: Icon(Icons.arrow_back));
    throw UnimplementedError();
  }

  @override
  Widget buildResults(BuildContext context) {
    close(context, query);
    return Container();

  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) return Container();

    return FutureBuilder<List<String>>(
      future: fetchSuggestions(query),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(snapshot.data![index]),
                onTap: () {
                  query = snapshot.data![index];
                  showResults(context);
                },
              );
            },
          );
        }
        return Center(child: CircularProgressIndicator());
      },
    );
  }

  Future<List<String>> fetchSuggestions(String term) async {
    final url = Uri.parse(
        "http://suggestqueries.google.com/complete/search?client=youtube&ds=yt&q=$term"
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      // A resposta do Google vem num formato fixo: [termo, [sugestões], ...]
      final List data = json.decode(response.body);
      return List<String>.from(data[1].map((item) => item[0]));
    } else {
      return [];
    }
  }
}