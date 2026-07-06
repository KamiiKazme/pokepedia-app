import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as  http;
import 'package:pokepedia/screens/pokemon_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override

  List pokepedia = [];d

    @override
    void initState() {
    // TODO: implement initState
    if(mounted){
      fetchData();
    }
    super.initState();
  }

  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Image.asset(
              'assets/images/pokeball.png',
              width: 250,
              fit: BoxFit.fitHeight,
            ),
          ),
          Positioned(
            top: 150,
            left: 20,
            child: Text("Pokepedia",
              style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold
              ),
            ),
          ),
          Positioned(
              top: 230,
              bottom: 0,
              width: width,
              child: Column(
                children: [
                  pokepedia != null?
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1.4
                          ),
                          itemCount: pokepedia.length,
                          itemBuilder: ( context, int index) {
                            var type = pokepedia[index]["type"][0];
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: type == "Grass" ? Colors.greenAccent :
                                    type == "Fire" ? Colors.redAccent :
                                    type == "Water" ? Colors.blueAccent :
                                    type == "Electric" ? Colors.yellowAccent:
                                    type == "Rock" ? Colors.grey :
                                    type == "Ground" ? Colors.brown :
                                    type == "Bug" ? Colors.lightGreenAccent :
                                    type == "Psychic" ? Colors.indigo :
                                    type == "Fighting" ? Colors.orange:
                                    type == "Ghost" ? Colors.deepPurple :
                                    type == "Normal" ? Colors.black26 :
                                    type == "Poison" ? Colors.deepPurpleAccent :
                                    Colors.pinkAccent,
                                  ),
                                    child: Stack(
                                      children:[
                                        Positioned(
                                          bottom: -10,
                                          right: -10,
                                          child: Image.asset(
                                            'assets/images/pokeball.png',
                                            width: 100,
                                            fit: BoxFit.fitHeight,
                                          ),
                                        ),
                                        Positioned(
                                          top: 15,
                                          left: 10,
                                          child: Text(pokepedia[index]['name'],style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),
                                          ),
                                        ),
                                        Positioned(
                                          top: 40,
                                          left: 10,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(Radius.circular(15)),
                                              color: Colors.white30
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 8,right: 8,top: 4,bottom: 4),
                                              child: Text(type.toString(),
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 5,
                                            right: 5,
                                            child: CachedNetworkImage(
                                                imageUrl: pokepedia[index]['img'],
                                                height: 100,
                                                fit: BoxFit.fill,
                                            ),
                                        ),
                                    ],
                                    ),
                                ),
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (_) => PokemonDetails(
                                        tag: index,
                                        pokedetails: pokepedia[index],
                                        color: type == "Grass" ? Colors.greenAccent :
                                        type == "Fire" ? Colors.redAccent :
                                        type == "Water" ? Colors.blueAccent :
                                        type == "Electric" ? Colors.yellowAccent:
                                        type == "Rock" ? Colors.grey :
                                        type == "Ground" ? Colors.brown :
                                        type == "Bug" ? Colors.lightGreenAccent :
                                        type == "Psychic" ? Colors.indigo :
                                        type == "Fighting" ? Colors.orange:
                                        type == "Ghost" ? Colors.deepPurple :
                                        type == "Normal" ? Colors.grey :
                                        type == "Poison" ? Colors.deepPurpleAccent :
                                        Colors.pinkAccent,
                                      )));
                                },
                              ),
                            );
                            },
                        ),
                      ): Center(
      child: CircularProgressIndicator(),
      )
                ],
              ),
          ),
        ],
      ),
    );
  }
  void fetchData(){
    var url = Uri.http("raw.githubusercontent.com","Biuni/PokemonGO-Pokedex/master/pokedex.json");
    http.get(url).then((value){
      if(value.statusCode == 200){
        var decodedData = jsonDecode(value.body);
        pokepedia = decodedData["pokemon"];
        setState(() {

        });
      }
    });
  }
}
