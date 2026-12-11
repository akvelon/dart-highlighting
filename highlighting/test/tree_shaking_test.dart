@Timeout(Duration(minutes: 5))
library tree_shaking_test;

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// A string found only in the Mathematica grammar's symbol list.
const _mathematicaOnly = 'AASTriangle';

void main() {
  late Directory out;

  setUpAll(() => out = Directory.systemTemp.createTempSync('tree_shaking'));
  tearDownAll(() => out.deleteSync(recursive: true));

  Future<List<int>> compile(String name) async {
    final snapshot = p.join(out.path, '$name.aot');
    final result = await Process.run(Platform.resolvedExecutable, [
      'compile',
      'aot-snapshot',
      p.join('test', 'tree_shaking', '$name.dart'),
      '-o',
      snapshot,
    ]);
    expect(result.exitCode, 0, reason: '${result.stdout}${result.stderr}');
    return File(snapshot).readAsBytesSync();
  }

  bool holds(List<int> bytes, String text) {
    final pattern = text.codeUnits;
    outer:
    for (var i = 0; i + pattern.length <= bytes.length; i++) {
      for (var j = 0; j < pattern.length; j++) {
        if (bytes[i + j] != pattern[j]) continue outer;
      }
      return true;
    }
    return false;
  }

  test('the top-level highlight compiles in every built-in language', () async {
    expect(holds(await compile('builtin'), _mathematicaOnly), isTrue);
  });

  test('Highlight.registeredOnly compiles in only the registered languages',
      () async {
    final registered = await compile('registered_only');
    final builtin = await compile('builtin');

    expect(holds(registered, _mathematicaOnly), isFalse);
    expect(registered.length, lessThan(builtin.length ~/ 2));
  });
}
