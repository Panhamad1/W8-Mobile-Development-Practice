import 'package:flutter/material.dart';

import 'model_ex4/joke.dart';
import 'data_ex4/jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(const MaterialApp(home: JokesScreen()));

class JokesScreen extends StatefulWidget {
  const JokesScreen({super.key});

  @override
  State<JokesScreen> createState() => _JokesScreenState();
}

class _JokesScreenState extends State<JokesScreen> {
  // null means no joke is selected. One ID allows only one favorite.
  int? favoriteJokeId;

  void selectFavorite(int jokeId) {
    setState(() {
      favoriteJokeId = favoriteJokeId == jokeId ? null : jokeId;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: ListView(
        children: [
          for (final joke in jokes)
            FavoriteCard(
              joke: joke,
              isFavorite: favoriteJokeId == joke.id,
              onFavorite: () => selectFavorite(joke.id),
            ),
        ],
      ),
    );
  }
}
class FavoriteCard extends StatefulWidget {
  const FavoriteCard({
    super.key,
    required this.joke,
    required this.isFavorite,
    required this.onFavorite,
  });
  final Joke joke;
  final bool isFavorite;
  final VoidCallback onFavorite;

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  // The parent owns the selection; this card reads its inputs via widget.

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.joke.title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(widget.joke.description),
              ],
            ),
          ),
          IconButton(
            onPressed: widget.onFavorite,
            icon: Icon(
              widget.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: widget.isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
