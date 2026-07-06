import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PokemonDetails extends StatefulWidget {
  final tag;
  final pokedetails;
  final Color color;
  const PokemonDetails({super.key, this.tag, this.pokedetails, required this.color});

  @override
  State<PokemonDetails> createState() => _PokemonDetailsState();
}

class _PokemonDetailsState extends State<PokemonDetails> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: widget.color,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 30,
            ),
            ),
          ),
          Positioned(
            top:90,
            left: 20,
            child: Text(widget.pokedetails['name'],
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Colors.white
              ),
            ),
          ),
          Positioned(
            top: 130,
            left: 20,
            child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.black26),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(widget.pokedetails['type'].join(','),style: TextStyle(color: Colors.white,fontSize: 18),
              ),
            ),
          ),
          ),
          Positioned(
            top: height * 0.18,
            right: -30,
            child: Image.asset(
              'assets/images/pokeball.png',
              width: 200,
              fit: BoxFit.fitHeight,
            ),
          ),
          Positioned(
            top: height * 0.15,
            left: (width/2)-190,
            child: CachedNetworkImage(
              imageUrl: widget.pokedetails['img'],
              height: 250,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
              bottom: 0,
              child: Container(
                width: width,
                height: height*0.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: width*0.3,
                              child: Text(
                                "Name :",
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.blueGrey,
                                ),
                              ),
                            ),
                            Container(
                              child: Text(
                                widget.pokedetails['name'],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: width*0.3,
                              child: Text(
                                "Height:",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                            Container(
                              child: Text(
                                widget.pokedetails['height'],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: width*0.3,
                              child: Text(
                                "Weight:",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                            Container(
                              child: Text(
                                widget.pokedetails['weight'],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: width*0.3,
                              child: Text(
                                "Spwan Time:",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                            Container(
                              child: Text(
                                widget.pokedetails['spawn_time'],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: width*0.3,
                              child: Text(
                                "Weakness:",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                            Container(
                              child: Text(
                                widget.pokedetails['weaknesses'].join(', '),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: width*0.3,
                              child: Text(
                                "Evolution:",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blueGrey,
                                ),
                              ),
                            ),
                            widget.pokedetails['next_evolution'] != null?
                                SizedBox(
                                  height: 20,
                                  width: width * 0.5,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: widget.pokedetails['next_evolution'].length,
                                    itemBuilder: (context,index){
                                      return Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Text(
                                          widget.pokedetails['next_evolution'][index]['name'],
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                      }),
                                ): Text("Maxed out",style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ),
        ],
      ),
    );
  }
}
