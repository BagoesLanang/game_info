import 'package:flutter/material.dart';
import 'model/game.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Game> games = [
    Game(
    title: 'Valorant', 
    developer: 'Riot Games', 
    releaseDate: 'June 2, 2020', 
    desc: 'Valorant adalah game tactical hero shooter 5v5 berbasis karakter yang mengutamakan ketepatan menembak dan penggunaan kemampuan unik agen untuk memenangkan setiap ronde. Game ini menuntut kerja sama tim dan strategi yang sangat mendalam..', 
    image: 'assets/valorant.png' 
  ),
  Game(
    title: 'Ghost of Tsushima', 
    developer: 'Sucker Punch', 
    releaseDate: 'July 17, 2020', 
    desc: 'Sebuah game aksi-petualangan berlatar belakang invasi Mongol ke Pulau Tsushima pada abad ke-13. Pemain berperan sebagai Jin Sakai, seorang samurai yang harus memilih antara kehormatan sebagai samurai atau menggunakan cara-cara terlarang demi membebaskan tanah airnya..', 
    image: 'assets/gtsusima.png'
  ),
  Game(
    title: 'EA FC 25', 
    developer: 'EA Sports', 
    releaseDate: 'September 2024', 
    desc: 'Generasi terbaru dari simulasi sepak bola terpopuler di dunia. Menawarkan pengalaman permainan yang lebih realistis dengan teknologi HyperMotionV, pembaruan taktik tim yang lebih dinamis, dan lisensi resmi liga-liga top dunia untuk memberikan pengalaman bermain yang paling otentik.', 
    image: 'assets/fc25.png' 
  ),
  
  ];
  
  List<Game> _foundGames = [];
  
  @override
  void initState() {
    _foundGames = games;
    super.initState();
  }

  void _runFilter(String keyword) {
    setState(() {
      _foundGames = games.where((g) => g.title.toLowerCase().contains(keyword.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome, ${widget.username}")),
      body: Column(
        children: [
          TextField(onChanged: _runFilter, decoration: const InputDecoration(labelText: 'Search Game', prefixIcon: Icon(Icons.search))),
          Expanded(
            child: ListView.builder(
              itemCount: _foundGames.length,
              itemBuilder: (context, index) => Card(
                child: ListTile(
                  leading: Image.asset(_foundGames[index].image, width: 50),
                  title: Text(_foundGames[index].title),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(game: _foundGames[index]))),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}