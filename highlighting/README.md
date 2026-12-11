# highlighting

Code syntax highlighting library for over 190 languages.

If you are looking for the Flutter widget, see
[flutter_highlighting](https://pub.dev/packages/flutter_highlighting).

This package is a port of [HighlightJS](https://highlightjs.org) project into Dart.
It is periodically updated from the original JavaScript version with an automated script.

## Usage

```dart
import 'package:highlighting/highlighting.dart';
import 'package:highlighting/languages/dart.dart';

void main() {
  final source = '''main() {
  print('Highlighting by Akvelon.');
}
''';

  highlight.registerLanguage(dart);

  final highlighted = highlight.parse(source, languageId: dart.id);
  final html = highlighted.toHtml();
  print(html); // HTML string
}
```

### Only the languages you register

The top-level `highlight` knows every built-in language, so a program that
uses it compiles in all of them. To keep only the grammars a program
imports, create its own highlighter with `Highlight.registeredOnly()`:

```dart
import 'package:highlighting/highlighting.dart';
import 'package:highlighting/languages/dart.dart';

final highlighter = Highlight.registeredOnly()..registerLanguage(dart);

void main() {
  print(highlighter.parse('var a = 1;', languageId: dart.id).toHtml());
}
```

A sub-language that is not registered, such as CSS inside HTML, is left as
plain text.

## Versions and Migration

The package uses its own version numbering in addition to that of HighlightJS.
For example, the version `0.9.0+11.8.0` means that it is:

- Version `0.9.0` of the Dart package itself, and it contains breaking changes
  over the version `0.8.x`.
- Ported from HighlightJS version `11.8.0`.

This allows the `pub` tool to automatically guard you against breaking changes.

Migration guides:

- [Migrating from highlight to v0.9](https://github.com/akvelon/dart-highlighting/blob/main/doc/migrating.md).

## Maintainer's Guide

- [Maintainer's Guide](https://github.com/akvelon/dart-highlighting/blob/main/doc/maintainers_guide.md)
  on how the automatic porting works.
- [How we Ported HighlightJS to Dart](https://medium.com/akvelon/how-we-ported-highlightjs-to-dart-82b107415fbd) on Medium.

## References

- [All available languages](https://github.com/akvelon/dart-highlighting/tree/main/highlighting/lib/languages).
