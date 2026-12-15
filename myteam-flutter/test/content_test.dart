import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:myteam_multiplepage_website/data/content.dart';

void main() {
  test('every asset referenced by the content exists', () {
    final assets = [
      for (final f in [...features, ...contactTopics]) f.icon,
      for (final t in testimonials) t.avatar,
      for (final d in directors) d.avatar,
      for (final c in clients) c.asset,
    ];
    for (final asset in assets) {
      expect(File(asset).existsSync(), isTrue, reason: '$asset is missing');
    }
  });

  test('the About page lists the six directors of the design', () {
    expect(directors.map((d) => d.name), [
      'Nikita Marks',
      'Christian Duncan',
      'Cruz Hamer',
      'Drake Heaton',
      'Griffin Wise',
      'Aden Allan',
    ]);
  });
}
