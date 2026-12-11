# EPUB builder (`epub_builder`)

A simple, lightweight EPUB 3 file builder in pure Dart with a minimal set of input data (authors, title, chapter list) and optional metadata, cover image, and custom CSS.

## Features

- **EPUB 3 Compliant:** Passes **EPUBCheck** (100/100 syntax score) with zero errors.
- **Accessible by Default:** Includes Schema.org accessibility metadata, language attributes (`lang` / `xml:lang`), and ARIA roles, passing **Ace by DAISY** checks (100/100 accessibility score).
- **Legacy Reader Support:** Automatically generates an EPUB 2 compatible `toc.ncx` alongside `nav.xhtml` for smooth performance on older e-ink readers (such as PocketBook / Adobe RMSDK).
- **Flexible Content:** Build books from plain text or raw XHTML, with support for nested subchapters, internal anchors, custom CSS, and cover images (`JPEG`, `PNG`, `GIF`, `SVG`, `WebP`).

## Getting started

Add the package from pub.dev:

```shell
dart pub add epub_builder
# or
flutter pub add epub_builder
```

Or add directly from Git:

```shell
dart pub add epub_builder --git-url=https://github.com/adkrix/epub_builder.git --git-ref=main
# or
flutter pub add epub_builder --git-url=https://github.com/adkrix/epub_builder.git --git-ref=main
```

## Usage

```dart
import 'dart:io';
import 'package:epub_builder/epub_builder.dart';

void main() {
  final book = EpubBook.create(
    title: 'Do it stupendously!',
    authors: ['John Doe', 'Jane Doe'],
    language: 'en',
  );

  book.addChapter(
    EpubChapter.fromBodyHtml('Chapter 1', '<p>Content of Chapter 1</p>'),
  );
  book.addChapter(
    EpubChapter.fromBodyHtml('Chapter 2', '<p>Content of Chapter 2</p>'),
  );

  final bytes = EpubBuilder(book).encode();
  if (bytes != null) {
    File('example_out/new.epub').writeAsBytesSync(bytes);
  }
}
```

- [Minimalistic example](example/example_min.dart)
- [Full example](example/example_max.dart)

## Edit `EpubBook.create` data as `Map<String, String?>`

- See package: [config_map_form](https://pub.dev/packages/config_map_form)
- See example: [epub_form.dart](https://github.com/adkrix/config_map_form/blob/main/example/lib/epub_form.dart)

## Development

- Install `dart` (SDK `^3.11.0`)
- Install `yq` (optional, for the `./wrk` helper script)

markdown
## Publishing

1. Commit changes
2. Update version in `pubspec.yaml`
3. Update `CHANGELOG.md`
4. Run local package analysis:
   ```shell
   pana -
   ```
5. Create version commit:
   ```shell
   ./wrk -cp
   ```
6. Verify archive before publishing:
   ```shell
   dart pub publish --dry-run
   ```
7. Publish release:
   ```shell
   dart pub publish
   ```
## Used EPUB checker

https://bookery.app/epub_validation