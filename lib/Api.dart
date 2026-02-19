import 'package:http/http.dart' as http;
import 'dart:convert';

import 'model/Video.dart';

const youtube_key = "AIzaSyATt_zjnGPKPTFLLL5WXUQnCF4bT0yPLNE";
const _url_base = "www.googleapis.com";
const _id_canal = "UC-Eh1lR_tWVtv9AvxLybMtQ";
const _maxResults = 50;


class Api {
  Future<List<Video>> pesquisar(String pesquisa) async {
    Map<String, String> parametros = {
      "part":"snippet",
      "type":"video",
      "maxResults":"$_maxResults",
      "order":"date",
      "key":"$youtube_key",
      //"channelId":"$_id_canal",
      "q":"$pesquisa"
    };
    var url = Uri.https(
        _url_base,
        "/youtube/v3/search",
        parametros
    );
    http.Response response = await http.get(url);
    if(response.statusCode == 200){
      Map<String, dynamic> dadosJson = json.decode( response.body);
      List<Video> videos = dadosJson["items"].map<Video>(
          (map){
            return Video.fromJson(map);
          }
      ).toList();

      return videos;
      /*for(var video in dadosJson["items"]){
        print("Resultado: " + video.toString());
      }*/
      //print("Resultado: " + dadosJson["items"].toString());
    }else{
      print("Deu ruim ${response.body}");
      return [];
    }

  }
}