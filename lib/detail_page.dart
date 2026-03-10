import 'package:flutter/material.dart';
import 'model/game.dart';

class DetailPage extends StatefulWidget {
  final Game game;
  const DetailPage({super.key, required this.game});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isLiked = false;

  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text(widget.game.title)),
    body: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Image.asset(widget.game.image, width: double.infinity, height: 250, fit: BoxFit.cover),
          
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                  children: [
                    Expanded(
                      child: Text(
                        widget.game.title, 
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
                      ),
                    ),
                    IconButton(
                      icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border, color: Colors.red, size: 30),
                      onPressed: () => setState(() => isLiked = !isLiked),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text("${widget.game.developer} - ${widget.game.releaseDate}", 
                     style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 15),
                Text(widget.game.desc, textAlign: TextAlign.justify),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
}