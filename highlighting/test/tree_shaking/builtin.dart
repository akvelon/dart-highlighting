// ignore_for_file: avoid_print

import 'package:highlighting/highlighting.dart';

void main() {
  print(highlight.parse('var a = 1;', languageId: 'dart').toHtml());
}
