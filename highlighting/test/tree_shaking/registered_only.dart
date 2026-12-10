// ignore_for_file: avoid_print

import 'package:highlighting/highlighting.dart';
import 'package:highlighting/languages/dart.dart';

void main() {
  final highlighter = Highlight.registeredOnly()..registerLanguage(dart);
  print(highlighter.parse('var a = 1;', languageId: 'dart').toHtml());
}
