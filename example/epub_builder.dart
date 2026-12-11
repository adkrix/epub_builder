import 'dart:io';

import 'package:epub_builder/epub_builder.dart';

void main() {
  final book = EpubBook.create(
    title: 'Example book',
    authors: ['John J. Johnson', 'John P. Dow'],
  );

  book.addChapter(
    EpubChapter.fromBodyHtml(
      'Introduction',
      '<p>Text of introduction with <em>italic</em> and <strong>bold</strong> text.</p>',
    ),
  );

  book.addChapter(
    EpubChapter.fromBodyText(
      'Chapter 1',
      'First paragraph of plain text.\nSecond paragraph automatically wrapped in <p> tags.',
    ),
  );

  final bytes = EpubBuilder(book).encode();
  if (bytes != null) {
    final outDir = Directory('example_out')..createSync(recursive: true);
    final file = File('${outDir.path}/example.epub');
    file.writeAsBytesSync(bytes);
    print('Saved: ${file.path}');
  } else {
    print('Empty result');
  }
}
