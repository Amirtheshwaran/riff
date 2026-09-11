import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/shared/models/riff_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('RiffTheme tokens are properly defined', () {
    expect(RiffTheme.neonYellow, const Color(0xFFFFE600));
    expect(RiffTheme.cyberCyan, const Color(0xFF00E5FF));
    expect(RiffTheme.darkTheme.brightness, Brightness.dark);
  });

  test('RiffModel supports video, text and photo types', () {
    final textRiff = RiffModel(
      id: 'test-1',
      authorId: 'u-test',
      authorName: 'Tester',
      authorHandle: '@tester',
      isMasked: false,
      maskColorHex: '#FFE600',
      type: RiffType.text,
      caption: 'Test caption',
      textTake: 'This is a hot take',
      soundTitle: 'Original Audio',
      likeCount: 10,
      commentCount: 2,
      quoteCount: 1,
      createdAt: DateTime.now(),
    );

    expect(textRiff.type, RiffType.text);
    expect(textRiff.textTake, 'This is a hot take');
  });
}
