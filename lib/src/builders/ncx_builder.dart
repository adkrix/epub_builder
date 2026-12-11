import 'package:xml/xml.dart' as xml;

import '../model/model.dart';

/// Builder for the EPUB 2 NCX navigation document (`toc.ncx`) for legacy reader compatibility.
class NcxBuilder {
  /// The source book model.
  final EpubBook book;

  /// The underlying XML builder instance.
  late final xml.XmlBuilder builder;
  int _playOrder = 0;

  /// Creates an [NcxBuilder] for the given [book].
  NcxBuilder(this.book) {
    builder = xml.XmlBuilder();
    builder.processing('xml', 'version="1.0" encoding="utf-8"');
  }

  /// Builds the complete `toc.ncx` XML document.
  xml.XmlBuilder build() {
    _playOrder = 0;

    builder.element(
      'ncx',
      attributes: {
        'xmlns': 'http://www.daisy.org/z3986/2005/ncx/',
        'version': '2005-1',
      },
      nest: () {
        builder.element(
          'head',
          nest: () {
            builder.element(
              'meta',
              attributes: {
                'name': 'dtb:uid',
                'content': book.metadata.identifier,
              },
            );
            builder.element(
              'meta',
              attributes: {
                'name': 'dtb:depth',
                'content': '${_calculateDepth(book.chapters)}',
              },
            );
            builder.element(
              'meta',
              attributes: {'name': 'dtb:totalPageCount', 'content': '0'},
            );
            builder.element(
              'meta',
              attributes: {'name': 'dtb:maxPageNumber', 'content': '0'},
            );
          },
        );
        builder.element(
          'docTitle',
          nest: () {
            builder.element('text', nest: book.title);
          },
        );
        builder.element(
          'navMap',
          nest: () {
            for (final chapter in book.chapters) {
              _navPoint(chapter);
            }
          },
        );
      },
    );

    return builder;
  }

  void _navPoint(EpubChapter chapter) {
    _playOrder++;
    final currentOrder = _playOrder;

    builder.element(
      'navPoint',
      attributes: {
        'id': 'navPoint-$currentOrder',
        'playOrder': '$currentOrder',
      },
      nest: () {
        builder.element(
          'navLabel',
          nest: () {
            builder.element('text', nest: chapter.title);
          },
        );
        builder.element('content', attributes: {'src': chapter.hrefAnchor});

        for (final anchor in chapter.anchors) {
          if (anchor.isEmpty) continue;
          _playOrder++;
          final anchorOrder = _playOrder;
          builder.element(
            'navPoint',
            attributes: {
              'id': 'navPoint-$anchorOrder',
              'playOrder': '$anchorOrder',
            },
            nest: () {
              builder.element(
                'navLabel',
                nest: () {
                  builder.element('text', nest: anchor.title);
                },
              );
              builder.element(
                'content',
                attributes: {'src': '${chapter.href}#${anchor.hash}'},
              );
            },
          );
        }

        for (final child in chapter.children) {
          _navPoint(child);
        }
      },
    );
  }

  int _calculateDepth(List<EpubChapter> chapters) {
    if (chapters.isEmpty) return 1;
    int maxChildDepth = 0;
    for (final ch in chapters) {
      int d = 1;
      if (ch.children.isNotEmpty) {
        d += _calculateDepth(ch.children);
      } else if (ch.anchors.any((a) => a.isNotEmpty)) {
        d += 1;
      }
      if (d > maxChildDepth) maxChildDepth = d;
    }
    return maxChildDepth;
  }
}
