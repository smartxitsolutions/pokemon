import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PokemonDetails extends StatefulWidget {
  final tag;
  final pokeDetails;
  final Color color;

  const PokemonDetails({
    super.key,
    this.tag,
    this.pokeDetails,
    required this.color,
  });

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
            top: 18,
              left: 10,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back, size: 30, color: Colors.black),
            ),
          ),
          Positioned(
            top: 70,
              left: 18,
              child: Text(
                widget.pokeDetails["name"],
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
          ),
          Positioned(
            top: 110,
              left: 30,
              child: Container(
                child: Text(
                  widget.pokeDetails['type'].join(' , '),
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              )
          ),Positioned(
            top: 130,
            right: -50,
            child: Image.asset(
              'assets/images/game.png',
              width: 180,
              fit: BoxFit.fitHeight,
            ),
          ),
          Positioned(
            top: 100,
            child: CachedNetworkImage(
              imageUrl: widget.pokeDetails["img"],
              height: 180,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              height: height * 0.6,
              width: width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Container(
                            width: width*0.3,
                            child: Text(
                              "Name",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.blueGrey
                              ),
                            ),
                          ),
                          Container(
                            child: Text(
                              widget.pokeDetails["name"],
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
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
                              "Height",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey
                              ),
                            ),
                          ),
                          Container(
                            child: Text(
                              widget.pokeDetails["height"],
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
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
                              "Weight",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey
                              ),
                            ),
                          ),
                          Container(
                            child: Text(
                              widget.pokeDetails["weight"],
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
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
                              "Spawn Time",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey
                              ),
                            ),
                          ),
                          Container(
                            child: Text(
                              widget.pokeDetails["spawn_time"],
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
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
                              "Weakness",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey
                              ),
                            ),
                          ),
                          Container(
                            child: Text(
                              widget.pokeDetails["weaknesses"].join(","),
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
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
                              "Evolution",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueGrey
                              ),
                            ),
                          ),
                          widget.pokeDetails['next_evolution'] != null ?
                              SizedBox(
                                height: 18,
                                width: width*0.5,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: widget.pokeDetails["next_evolution"].length,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 8.0,),
                                      child: Text(
                                        widget.pokeDetails["next_evolution"][index]["name"],
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.blueGrey,
                                            fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    );
                                  }
                                ),
                              ): Text(
                            "Maxed Out",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.bold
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
