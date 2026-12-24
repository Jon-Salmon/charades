import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../generated/assets.gen.dart';

// Picker order runs from broadly familiar clues to specialist topics.
final gameCategories = [
  GameCategory(name: "Animals", icon: Icons.pets, wordsPath: Assets.words.animals),
  GameCategory(name: "Food", icon: Icons.fastfood, wordsPath: Assets.words.food),
  GameCategory(name: "Everyday Actions", icon: Icons.directions_walk, wordsPath: Assets.words.everydayActions),
  GameCategory(name: "Household Objects", icon: Icons.chair, wordsPath: Assets.words.householdObjects),
  GameCategory(name: "Jobs", icon: Icons.work, wordsPath: Assets.words.jobs),
  GameCategory(name: "Christmas", icon: Icons.park, wordsPath: Assets.words.christmas),
  GameCategory(name: "Modes of Transport", icon: Icons.directions_transit, wordsPath: Assets.words.modesOfTransport),
  GameCategory(name: "Hobbies", icon: Icons.palette, wordsPath: Assets.words.hobbies),
  GameCategory(name: "Nature", icon: Icons.landscape, wordsPath: Assets.words.nature),
  GameCategory(name: "Sports", icon: Icons.sports, wordsPath: Assets.words.sports),
  GameCategory(name: "Movies", icon: Icons.movie, wordsPath: Assets.words.movies),
  GameCategory(name: "TV Shows", icon: Icons.tv, wordsPath: Assets.words.tvShows),
  GameCategory(name: "Music", icon: Icons.music_note, wordsPath: Assets.words.music),
  GameCategory(name: "Countries", icon: Icons.location_city, wordsPath: Assets.words.contries),
  GameCategory(name: "Fairy Tales", icon: Icons.book, wordsPath: Assets.words.fairyTales),
  GameCategory(name: "Brands", icon: Icons.business, wordsPath: Assets.words.brands),
  GameCategory(name: "Celebrities", icon: Icons.person, wordsPath: Assets.words.celebrities),
  GameCategory(name: "British Chocolate Bars", icon: Icons.cookie, wordsPath: Assets.words.britishChocolateBars),
  GameCategory(name: "British Snacks", icon: Icons.takeout_dining, wordsPath: Assets.words.britishSnacks),
  GameCategory(name: "British Cereals", icon: Icons.breakfast_dining, wordsPath: Assets.words.britishCereals),
  GameCategory(name: "Musical Instruments", icon: Icons.piano, wordsPath: Assets.words.musicalInstruments),
  GameCategory(name: "Karaoke Songs", icon: Icons.music_note, wordsPath: Assets.words.karaokeSongs),
  GameCategory(name: "Heroes and Villains", icon: Icons.person, wordsPath: Assets.words.herosAndVillians),
  GameCategory(name: "Historical Figures", icon: Icons.person, wordsPath: Assets.words.historicalFigures),
  GameCategory(name: "European Capitals", icon: Icons.location_city, wordsPath: Assets.words.europeanCapitals),
  GameCategory(name: "Science", icon: Icons.science, wordsPath: Assets.words.science),
  GameCategory(name: "Literature", icon: Icons.book, wordsPath: Assets.words.literature),
  GameCategory(name: "Video Games", icon: Icons.videogame_asset, wordsPath: Assets.words.videoGames),
  GameCategory(name: "Sports Legends", icon: Icons.sports, wordsPath: Assets.words.sportsLegends),
  GameCategory(name: "Musicals", icon: Icons.music_note, wordsPath: Assets.words.musicals),
  GameCategory(name: "Harry Potter", icon: Icons.book, wordsPath: Assets.words.harryPotter),
  GameCategory(name: "Star Wars", icon: Icons.star, wordsPath: Assets.words.starWars),
  GameCategory(name: "British Sitcoms", icon: Icons.tv, wordsPath: Assets.words.britishSitComms),
  GameCategory(name: "Bible Stories", icon: Icons.book, wordsPath: Assets.words.bibleStories),
  GameCategory(name: "Biology", icon: Icons.biotech, wordsPath: Assets.words.biology),
  GameCategory(name: "Physics", icon: Icons.bolt, wordsPath: Assets.words.physics),
  GameCategory(name: "Chemistry", icon: Icons.science, wordsPath: Assets.words.chemistry),
  GameCategory(name: "Bible Books", icon: Icons.book, wordsPath: Assets.words.bibleBooks),
  GameCategory(name: "Doctor Who (9–11)", icon: Icons.access_time, wordsPath: Assets.words.doctorWho),
  GameCategory(name: "Dad's Army", icon: Icons.shield, wordsPath: Assets.words.dadsArmy),
  GameCategory(name: "Sailing Terms", icon: Icons.sailing, wordsPath: Assets.words.sailingTerms),
];

class GameCategory {
  final String name;
  final IconData icon;
  final String wordsPath;

  const GameCategory({required this.name, this.icon = Icons.category, required this.wordsPath});

  Future<List<String>> loadWords() async {
    final data = await rootBundle.loadString(wordsPath);
    return data.split("\n").map((e) => e.trim()).where((o) => o.isNotEmpty).toList();
  }
}
