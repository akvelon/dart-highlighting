import 'package:highlighting/highlighting.dart';
import 'package:highlighting/languages/clojure-repl.dart';
import 'package:highlighting/languages/clojure.dart';
import 'package:highlighting/languages/css.dart';
import 'package:highlighting/languages/dart.dart';
import 'package:highlighting/languages/xml.dart';
import 'package:test/test.dart';

void main() {
  const dartSource = "void main() {\n  print('Hello');\n}\n";
  const replSource = 'user=> (+ 1 2)\n';

  group('Highlight.registeredOnly', () {
    test('highlights a registered language as Highlight() does', () {
      final all = Highlight();
      final registered = Highlight.registeredOnly()..registerLanguage(dart);

      expect(
        registered.parse(dartSource, languageId: 'dart').toHtml(),
        all.parse(dartSource, languageId: 'dart').toHtml(),
      );
    });

    test('does not know a built-in language that is not registered', () {
      expect(
        Highlight().parse(dartSource, languageId: 'dart').toHtml(),
        contains('hljs-keyword'),
      );
      expect(
        () => Highlight.registeredOnly().parse(dartSource, languageId: 'dart'),
        throwsA(isA<Error>()),
      );
    });

    test('leaves an unregistered sub-language as plain text', () {
      final registered = Highlight.registeredOnly()
        ..registerLanguage(clojureRepl);

      final html =
          registered.parse(replSource, languageId: 'clojure-repl').toHtml();

      expect(html, contains('hljs-meta'));
      expect(html, contains('(+ 1 2)'));
      expect(html, isNot(contains('hljs-name')));
    });

    test('highlights a sub-language once it is registered', () {
      final registered = Highlight.registeredOnly()
        ..registerLanguage(clojureRepl)
        ..registerLanguage(clojure);

      expect(
        registered.parse(replSource, languageId: 'clojure-repl').toHtml(),
        Highlight().parse(replSource, languageId: 'clojure-repl').toHtml(),
      );
    });

    test('auto-detects sub-languages among registered ones only', () {
      const html = '<style>a { color: red; }</style><script>let x;</script>';
      final registered = Highlight.registeredOnly()
        ..registerLanguage(xml)
        ..registerLanguage(css);

      final out = registered.parse(html, languageId: 'xml').toHtml();

      expect(out, contains('hljs-selector-tag'));
      expect(out, contains('let x;'));
      expect(out, isNot(contains('hljs-keyword')));
    });
  });
}
