import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pokepidea/screen/pokemon_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var url =
      "https://raw.githubusercontent.com/Biuni/PokemonGO-Pokedex/master/pokedex.json";
  List pokepedia = [];

  void initState() {
    super.initState();
    if (mounted) {
      fetch();
    }
  }

  @override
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
              'assets/images/game.png',
              width: 200,
              fit: BoxFit.fitHeight,
            ),
          ),
          Positioned(
            top: 80,
            left: 20,
            child: Text(
              "Pokemon",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          Positioned(
            top: 150,
            bottom: 0,
            width: width,
            child: Column(
              children: [
                pokepedia != null
                    ? Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.2,
                              ),
                          itemCount: pokepedia.length,
                          itemBuilder: (context, index) {
                            var type = pokepedia[index]["type"][0];
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: type == "Grass"
                                        ? Colors.green
                                        : type == "Fire"
                                        ? Colors.red
                                        : type == "Water"
                                        ? Colors.blue
                                        : type == "Electric"
                                        ? Colors.yellow
                                        : type == "Rock"
                                        ? Colors.grey
                                        : type == "Ground"
                                        ? Colors.black
                                        : type == "Psychic"
                                        ? Colors.pink
                                        : type == "Bug"
                                        ? Colors.lightGreen
                                        : type == "Normal"
                                        ? Colors.lightBlue
                                        : type == "Ghost"
                                        ? Colors.deepPurple
                                        : type == "Poison"
                                        ? Colors.deepPurpleAccent
                                        : Colors.white,
                                  ),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        bottom: -10,
                                        right: -10,
                                        child: Image.asset(
                                          'assets/images/game.png',
                                          width: 100,
                                          fit: BoxFit.fitHeight,
                                        ),
                                      ),
                                      Positioned(
                                        top: 15,
                                        left: 10,
                                        child: Text(pokepedia[index]["name"]),
                                      ),
                                      Positioned(
                                        top: 35,
                                        left: 10,
                                        child: Container(
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 8.0,
                                              right: 8.0,
                                              top: 4.0,
                                              bottom: 4.0,
                                            ),
                                            child: Text(type.toString()),
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(10),
                                            ),
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 5,
                                        right: 5,
                                        child: CachedNetworkImage(
                                          imageUrl: pokepedia[index]["img"],
                                          height: 100,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => 
                                          PokemonDetails(tag: index
                                            ,pokeDetails: pokepedia[index],
                                            color: type == "Grass"
                                              ? Colors.green
                                              : type == "Fire"
                                              ? Colors.red
                                              : type == "Water"
                                              ? Colors.blue
                                              : type == "Electric"
                                              ? Colors.yellow
                                              : type == "Rock"
                                              ? Colors.grey
                                              : type == "Ground"
                                              ? Colors.black
                                              : type == "Psychic"
                                              ? Colors.pink
                                              : type == "Bug"
                                              ? Colors.lightGreen
                                              : type == "Normal"
                                              ? Colors.lightBlue
                                              : type == "Ghost"
                                              ? Colors.deepPurple
                                              : type == "Poison"
                                              ? Colors.deepPurpleAccent
                                              : Colors.white,)
                                    ));
                                }
                              ),
                            );
                          },
                        ),
                      )
                    : Center(child: CircularProgressIndicator()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /*
  child: ElevatedButton(
  onPressed: (){
  fetch();
  },
  child: Text("Button")
  ),
  ),*/
  void fetch() {
    var url = Uri.https(
      "raw.githubusercontent.com",
      "Biuni/PokemonGO-Pokedex/master/pokedex.json",
    );

    print(url);
    http.get(url).then((value) {
      print(value.body);
      if (value.statusCode == 200) {
        var decodeData = jsonDecode(value.body);
        pokepedia = decodeData["pokemon"];
        setState(() {});
      }
    });
  }
}
