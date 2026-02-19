import 'package:flutter/material.dart';
import 'package:youtube/Api.dart';
import 'package:youtube/model/Video.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class home_page extends StatefulWidget {

  String pesquisa;

  home_page ( this.pesquisa);

  @override
  State<home_page> createState() => _home_pageState();
}

class _home_pageState extends State<home_page> {

  _listarVideos( String pesquisa){
    Api api =  Api();
    return api.pesquisar(pesquisa);
  }

  @override
  Widget build(BuildContext context) {

    print("Teste apenas teste");
    return FutureBuilder<List<Video>>(
      future: _listarVideos(widget.pesquisa),
      builder: (contex, snapshot){
        switch (snapshot.connectionState){
          case ConnectionState.none:
          case ConnectionState.waiting:
            return Center(
              child: CircularProgressIndicator(),
            );
          case ConnectionState.active:
          case ConnectionState.done:
            if( snapshot.hasData){
              return ListView.separated(
                  itemBuilder: (context, index){
                    List<Video>? videos = snapshot.data;
                    Video? video = videos?[ index];

                    return GestureDetector(
                      onTap: () {
                        // 1. Criamos o controller
                        YoutubePlayerController _controller = YoutubePlayerController(
                          initialVideoId: video.id!, // Use o ! para garantir que o id existe
                          flags: YoutubePlayerFlags(
                            autoPlay: true,
                            mute: false, // Geralmente queremos som ao clicar no vídeo
                          ),
                        );

                        // 2. Usamos o Navigator para "empurrar" uma nova tela com o player
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Scaffold(
                              appBar: AppBar(title: Text(video.titulo!)),
                              body: Center(
                                child: YoutubePlayer(
                                  controller: _controller,
                                  showVideoProgressIndicator: true,
                                  bottomActions: [],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(video!.imagem!))
                            ),
                          ),
                          ListTile(
                            title: Text(video.titulo!),
                            subtitle: Text(video.canal!),
                          )
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => Divider(
                    height: 2,
                    color: Colors.grey,
                  ),
                  itemCount: snapshot.data!.length
              );
            }else{
              return Center(
                child: Text("Nenhum dados para exibir aqui danado!"),
              );
            }
        }
      },
    );
  }
}
