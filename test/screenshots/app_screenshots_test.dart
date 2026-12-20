import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('README screenshots are valid and exported for CI artifacts', () async {
    const names = [
      'dashboard-mobile.png',
      'trips-mobile.png',
      'energy-mobile.png',
      'statistics-mobile.png',
    ];

    final sourceDirectory = Directory('docs/assets/screenshots');
    final outputDirectory = Directory('build/screenshots');
    await outputDirectory.create(recursive: true);

    for (final name in names) {
      final source = File(
        '${sourceDirectory.path}${Platform.pathSeparator}$name',
      );
      expect(
        await source.exists(),
        isTrue,
        reason: 'Missing screenshot: $name',
      );
      final bytes = await source.readAsBytes();
      expect(
        bytes.length,
        greaterThan(10000),
        reason: 'Screenshot is too small: $name',
      );
      expect(bytes.take(8).toList(), [
        137,
        80,
        78,
        71,
        13,
        10,
        26,
        10,
      ], reason: 'Invalid PNG: $name');
      await source.copy(
        '${outputDirectory.path}${Platform.pathSeparator}$name',
      );
    }

    expect(Directory('build/screenshots').listSync(), hasLength(4));
  });
}
