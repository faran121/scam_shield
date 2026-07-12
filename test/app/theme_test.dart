import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scam_shield/app/theme.dart';

void main() {
  test('high contrast themes strengthen surface and outline colors', () {
    final light = ScamShieldTheme.light(highContrast: true).colorScheme;
    final dark = ScamShieldTheme.dark(highContrast: true).colorScheme;

    expect(light.surface, Colors.white);
    expect(dark.surface, Colors.black);
    expect(light.outline, isNot(ScamShieldTheme.light().colorScheme.outline));
    expect(dark.outline, isNot(ScamShieldTheme.dark().colorScheme.outline));
  });
}
