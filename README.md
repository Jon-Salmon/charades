# Charades!

An open source, free to play and ad free Charades game built in Flutter.

Feel free to contribute or report issues here on GitHub.


# Development

The project pins Flutter 3.50.4 through FVM. These commands install the pinned
SDK and run the app in debug mode.

    fvm install
    fvm flutter pub get
    fvm flutter run


## Code organization

Code is organized in a loose and shallow feature-first fashion.
In `lib/`, you'll therefore find directories such as `audio`,
`main_menu` or `settings`. Nothing fancy, but usable.

```text
lib
├── app_lifecycle
├── audio
├── game_internals
├── level_selection
├── main_menu
├── play_session
├── player_progress
├── settings
├── style
├── win_game
│
├── main.dart
└── router.dart
```

The state management approach is intentionally low-level. That way, it's easy to
take this project and run with it, without having to learn new paradigms, or having
to remember to run `flutter pub run build_runner watch`. You are,
of course, encouraged to use whatever paradigm, helper package or code generation
scheme that you prefer.


## Adding a word category

1. Create a UTF-8 text file in `assets/words/` with a snake_case name such as
   `british_cereals.txt`. Put one clue on each line. Clues can be words or
   phrases. The game trims surrounding whitespace and skips blank lines.
2. Aim for 50–100 distinct clues. Prefer familiar, playable entries and stop
   when the remaining options would make the pack too obscure. For product
   categories, use products and flavours currently sold in the UK.
3. Run `fvm dart run build_runner build` from the repo root to regenerate the
   `Assets.words` getters. Flutter already bundles the entire `assets/words/`
   directory, so adding a pack requires no change to `pubspec.yaml`.
4. Add a `GameCategory` to `gameCategories` in
   [`lib/level_selection/category.dart`](lib/level_selection/category.dart).
   Give it a unique display name, choose a Material icon, and use the generated
   getter for `wordsPath`, such as `Assets.words.britishCereals`. The picker uses
   this list in order. Place broadly familiar packs near the top and specialist
   packs near the bottom.
5. Run `fvm flutter run`, choose **Play**, and open the new pack to check that its
   clues load. Include the text file, the category entry, and the generated
   asset registry when committing the pack.

## Building for production

The iOS build targets iOS 15 or later. This command builds the app and opens
the archive in Xcode.

```shell
fvm flutter build ipa && open build/ios/archive/Runner.xcarchive
```

The Android build requires JDK 17 or later and supports devices running
Android 7.0 (API 24) or later. This command builds the bundle and opens its
output folder.

```shell
fvm flutter build appbundle && open build/app/outputs/bundle/release
```


## Icons

To generate the icon files, visit [IconKitchen](https://icon.kitchen/i/H4sIAAAAAAAAAzWPPQ7CMAyF72LWDBQJCXoBViS6IQan%2BWlEUpckBaGqd8eJ6BI5n%2F2enxd4o591gnYBhfHZDTpoaA36pAVI230n%2FoKNqJweMwgwG3MBra7gikq50RaPTBO0JwHR2SHXSlLOFGrptSlsLcaXzZFFPXmKDVvujmiMadi0okNB0uwZMsLRet573lf9bcCaIr1mF3tuCMglu%2FqH56FAavbltDtrVSSneMhR4vejJTzWH%2Bu%2B1CH9AAAA) and upload assets/icons/icon_blank.png.
