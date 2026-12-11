import 'package:xml/xml.dart' as xml;

import '../epub_defs.dart';
import '../util.dart';
import '../model/model.dart';

/// Builder for the OPF package document (`package.opf`).
class PackageBuilder {
  /// The source book model.
  final EpubBook book;

  /// The underlying XML builder instance.
  late final xml.XmlBuilder builder;

  /// Creates a [PackageBuilder] for the given [book].
  PackageBuilder(this.book) {
    builder = xml.XmlBuilder();
    builder.processing('xml', 'version="1.0"');
  }

  /// Builds the complete `package.opf` XML document.
  xml.XmlBuilder build() {
    final uid = book.metadata.identifier;

    builder.element(
      'package',
      attributes: {
        'xmlns': EpubDefs.opfNS,
        'version': '3.0',
        'unique-identifier': 'pub-identifier',
        'xml:lang': book.language,
      },
      nest: () {
        builder.element(
          'metadata',
          attributes: {'xmlns:dc': 'http://purl.org/dc/elements/1.1/'},
          nest: () {
            builder.element(
              'dc:identifier',
              attributes: {'id': 'pub-identifier'},
              nest: uid,
            );
            builder.element('dc:title', nest: book.title);
            if (book.description != null) {
              builder.element('dc:description', nest: book.description);
            }

            builder.element('dc:language', nest: book.language);

            for (final author in book.authors) {
              builder.element('dc:creator', nest: author);
            }

            final now = DateTime.now().toUtc();

            if (book.published != null) {
              builder.element('dc:date', nest: book.published);
            }

            builder.element(
              'meta',
              attributes: {'property': 'dcterms:modified'},
              nest: now.toIsoString(),
            );

            // Accessibility metadata (Schema.org)
            builder.element(
              'meta',
              attributes: {'property': 'schema:accessMode'},
              nest: 'textual',
            );
            if (book.coverImage != null) {
              builder.element(
                'meta',
                attributes: {'property': 'schema:accessMode'},
                nest: 'visual',
              );
            }
            builder.element(
              'meta',
              attributes: {'property': 'schema:accessModeSufficient'},
              nest: 'textual',
            );
            builder.element(
              'meta',
              attributes: {'property': 'schema:accessibilityFeature'},
              nest: 'tableOfContents',
            );
            builder.element(
              'meta',
              attributes: {'property': 'schema:accessibilityHazard'},
              nest: 'none',
            );
            builder.element(
              'meta',
              attributes: {'property': 'schema:accessibilitySummary'},
              nest:
                  'This publication conforms to EPUB Accessibility standards.',
            );
          },
        );
        manifest();
        spine();
      },
    );
    return builder;
  }

  /// Appends the `<manifest>` element containing all book resources.
  void manifest() {
    builder.element(
      'manifest',
      nest: () {
        for (var item in book.manifest) {
          builder.element('item', attributes: item.attributes);
        }
      },
    );
  }

  /// Appends the `<spine>` element defining the linear reading order.
  void spine() {
    builder.element(
      'spine',
      attributes: {'toc': 'ncx'},
      nest: () {
        for (var i in book.spine) {
          builder.element('itemref', attributes: i.attributes);
        }

        for (var chapter in book.chapters) {
          spineItem(chapter);
        }
        if (book.navigationInSpine) {
          builder.element('itemref', attributes: {'idref': 'nav'});
        }
      },
    );
  }

  /// Recursively appends `<itemref>` elements for [chapter] and its children.
  void spineItem(EpubChapter chapter) {
    final manifestItem = chapter.manifestItem;
    builder.element('itemref', attributes: {'idref': manifestItem.id});

    for (final child in chapter.children) {
      spineItem(child);
    }
  }
}
