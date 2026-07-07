import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../style/palette.dart';

Future showHowToPlayDialog(BuildContext context, {bool fromHelp = false}) async {
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => HowToPlayDialog(fromHelp: fromHelp),
  );
}

class HowToPlayDialog extends StatelessWidget {
  final bool fromHelp;

  const HowToPlayDialog({super.key, required this.fromHelp});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<Palette>();
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      backgroundColor: palette.backgroundSettings,
      title: Text(
        l10n.howToPlayTitle,
        style: TextStyle(fontFamily: "Permanent Marker", fontSize: 30, color: palette.ink),
        textAlign: TextAlign.center,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(fromHelp ? l10n.ok : l10n.playButton,
              style: TextStyle(fontFamily: "Permanent Marker", fontSize: 20, color: palette.ink)),
        ),
      ],
      content: SingleChildScrollView(
        child: Theme(
          data: Theme.of(context).copyWith(
            textTheme: Theme.of(context).textTheme.apply(bodyColor: palette.ink, fontSizeFactor: 1.1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                  leading: Transform.rotate(angle: pi / 2, child: const Icon(Icons.phone_android_sharp)),
                  title: Text(l10n.howToPlayStep1)),
              ListTile(leading: const Icon(Icons.check), title: Text(l10n.howToPlayStep2)),
              ListTile(leading: const Icon(Icons.skip_next), title: Text(l10n.howToPlayStep3)),
            ],
          ),
        ),
      ),
    );
  }
}
