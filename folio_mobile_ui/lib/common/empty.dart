/*
    Folio, the unofficial client for e-Kréta
    Copyright (C) 2025  Folio team

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU Affero General Public License as
    published by the Free Software Foundation, either version 3 of the
    License, or (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU Affero General Public License for more details.

    You should have received a copy of the GNU Affero General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>.
*/

import 'dart:math';

import 'package:folio/theme/colors/colors.dart';
import 'package:flutter/material.dart';

List<String> faces = [
  "(* ^ ω ^)",
  "(´ ∀ *)",
  "(o^▽^o)",
  "(⌒▽⌒)☆",
  "(￣ω￣)",
  "(◕ω◕)",
  "(⌒ω⌒)",
  "(☆ω☆)",
  "(^ヮ^)/",
  "(^ᗢ^)",
  "(≧ω≦)",
  "(/ω＼)",
  "(//▽//)",
  "ᕕ( ᐛ )ᕗ",
  "¯\\(ツ)/¯",
  "(￣▽￣)",
  "(ᓀ ᓀ)",
  "(・・?",
  "(・ω・)ﾉ",
  "(=^･ω･^=)",
  "( =ω= )",
  "(◕ω◕✿)",
  "(✿◠ω◠)"
];

class Empty extends StatelessWidget {
  const Empty({
    super.key,
    this.subtitle,
    this.alwaysRandom = false
  });

  final String? subtitle;
  final bool alwaysRandom;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    int index = alwaysRandom
        ? Random().nextInt(faces.length)
        : Random(DateTime.now().minute).nextInt(faces.length);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 14.0),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(24.0),
              ),
              child: Text(
                faces[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 14.0),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
