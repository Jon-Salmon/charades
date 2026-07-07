import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../generated/assets.gen.dart';
import '../l10n/app_localizations.dart';

final gameCategories = [
  GameCategory(id: "animals", icon: Icons.pets, wordsPath: Assets.words.animals, name: (l10n) => l10n.categoryAnimals),
  GameCategory(id: "food", icon: Icons.fastfood, wordsPath: Assets.words.food, name: (l10n) => l10n.categoryFood),
  GameCategory(id: "movies", icon: Icons.movie, wordsPath: Assets.words.movies, name: (l10n) => l10n.categoryMovies),
  GameCategory(
      id: "science", icon: Icons.science, wordsPath: Assets.words.science, name: (l10n) => l10n.categoryScience),
  GameCategory(
      id: "countries",
      icon: Icons.location_city,
      wordsPath: Assets.words.contries,
      name: (l10n) => l10n.categoryCountries),
  GameCategory(
      id: "fairy_tales",
      icon: Icons.book,
      wordsPath: Assets.words.fairyTales,
      name: (l10n) => l10n.categoryFairyTales),
  GameCategory(id: "sports", icon: Icons.sports, wordsPath: Assets.words.sports, name: (l10n) => l10n.categorySports),
  GameCategory(
      id: "brands", icon: Icons.business, wordsPath: Assets.words.brands, name: (l10n) => l10n.categoryBrands),
  GameCategory(id: "music", icon: Icons.music_note, wordsPath: Assets.words.music, name: (l10n) => l10n.categoryMusic),
  GameCategory(
      id: "musicals",
      icon: Icons.music_note,
      wordsPath: Assets.words.musicals,
      name: (l10n) => l10n.categoryMusicals),
  GameCategory(
      id: "bible_books",
      icon: Icons.book,
      wordsPath: Assets.words.bibleBooks,
      name: (l10n) => l10n.categoryBibleBooks),
  GameCategory(
      id: "bible_stories",
      icon: Icons.book,
      wordsPath: Assets.words.bibleStories,
      name: (l10n) => l10n.categoryBibleStories),
  GameCategory(
      id: "sports_legends",
      icon: Icons.sports,
      wordsPath: Assets.words.sportsLegends,
      name: (l10n) => l10n.categorySportsLegends),
  GameCategory(
      id: "celebrities",
      icon: Icons.person,
      wordsPath: Assets.words.celebrities,
      name: (l10n) => l10n.categoryCelebrities),
  GameCategory(
      id: "tv_shows", icon: Icons.tv, wordsPath: Assets.words.tvShows, name: (l10n) => l10n.categoryTvShows),
  GameCategory(
      id: "harry_potter",
      icon: Icons.book,
      wordsPath: Assets.words.harryPotter,
      name: (l10n) => l10n.categoryHarryPotter),
  GameCategory(
      id: "star_wars", icon: Icons.star, wordsPath: Assets.words.starWars, name: (l10n) => l10n.categoryStarWars),
  GameCategory(
      id: "heroes_and_villains",
      icon: Icons.person,
      wordsPath: Assets.words.herosAndVillians,
      name: (l10n) => l10n.categoryHeroesAndVillains),
  GameCategory(
      id: "historical_figures",
      icon: Icons.person,
      wordsPath: Assets.words.historicalFigures,
      name: (l10n) => l10n.categoryHistoricalFigures),
  GameCategory(
      id: "karaoke_songs",
      icon: Icons.music_note,
      wordsPath: Assets.words.karaokeSongs,
      name: (l10n) => l10n.categoryKaraokeSongs),
  GameCategory(
      id: "british_sitcoms",
      icon: Icons.tv,
      wordsPath: Assets.words.britishSitComms,
      name: (l10n) => l10n.categoryBritishSitcoms),
  GameCategory(
      id: "literature",
      icon: Icons.book,
      wordsPath: Assets.words.literature,
      name: (l10n) => l10n.categoryLiterature),
  GameCategory(
      id: "video_games",
      icon: Icons.videogame_asset,
      wordsPath: Assets.words.videoGames,
      name: (l10n) => l10n.categoryVideoGames),
];

class GameCategory {
  /// A stable, language-independent identifier used for routing and lookups.
  /// This must never change once shipped, since it can appear in navigation
  /// state (e.g. deep links or the "Play Again" route).
  final String id;

  final IconData icon;

  /// Path to the English word list asset for this category.
  final String wordsPath;

  /// Returns the localized display name for this category.
  final String Function(AppLocalizations l10n) name;

  const GameCategory({required this.id, this.icon = Icons.category, required this.wordsPath, required this.name});

  /// Path to the German word list asset for this category, mirrored under
  /// `assets/words/de/` with the same filename as [wordsPath].
  String get _germanWordsPath {
    final lastSlash = wordsPath.lastIndexOf('/');
    return '${wordsPath.substring(0, lastSlash)}/de${wordsPath.substring(lastSlash)}';
  }

  Future<List<String>> loadWords(Locale locale) async {
    final path = locale.languageCode == 'de' ? _germanWordsPath : wordsPath;
    final data = await rootBundle.loadString(path);
    return data.split("\n").map((e) => e.trim()).where((o) => o.isNotEmpty).toList();
  }
}
