import 'dart:convert';
import 'package:archive/archive.dart';
import 'package:xml/xml.dart' as xml;

import 'builders/builders.dart';
import 'epub_defs.dart';
import 'model/model.dart';

/// Base EPUB archive builder that compiles an [EpubBook] into binary bytes.
class EpubBuilder {
  /// The source book model containing metadata, chapters, and assets.
  final EpubBook book;

  /// Whether generated XML files should be formatted with indentation.
  final bool pretty;

  /// Creates an [EpubBuilder] for the given [book].
  const EpubBuilder(this.book, {this.pretty = true});

  /// Encodes the [book] into a compressed EPUB binary archive.
  List<int>? encode() {
    final archive = Archive();
    _write(archive);
    return ZipEncoder().encode(archive);
  }

  /// Populates the [archive] with all required EPUB files and metadata.
  void _write(Archive archive) {
    // mimetype
    archive.addFile(_mimetype());

    // META-INF/container.xml
    archive.addFile(
      ArchiveFile.string(EpubDefs.containerPath, EpubDefs.containerContent),
    );

    // EPUB/nav.xhtml
    final nav = ManifestItem(
      id: 'nav',
      href: EpubDefs.navHref,
      mediaType: 'application/xhtml+xml',
      properties: 'nav',
    );
    book.manifest.add(nav);

    // EPUB/toc.ncx
    final ncx = ManifestItem(
      id: 'ncx',
      href: EpubDefs.ncxHref,
      mediaType: 'application/x-dtbncx+xml',
    );
    book.manifest.add(ncx);

    // css
    _manifestCss();

    // cover-image
    final coverImageFiles = _addCoverImage();

    // EPUB/package.opf
    archive.addFile(
      _xmlFile(EpubDefs.opfArchPath, PackageBuilder(book).build()),
    );

    // EPUB/xhtml/*
    final fileNameSet = <String>{};
    for (var ch in book.chapters) {
      _writeChapter(archive, ch, fileNameSet);
    }

    archive.addFile(ArchiveFile.string(EpubDefs.cssArchPath, book.cssContent));

    for (final archFile in coverImageFiles) {
      archive.addFile(archFile);
    }

    archive.addFile(
      _xmlFile(EpubDefs.navArchPath, NavigationBuilder(book).build()),
    );

    archive.addFile(_xmlFile(EpubDefs.ncxArchPath, NcxBuilder(book).build()));
  }

  /// Creates the uncompressed `mimetype` entry required as the first file in an EPUB archive.
  ArchiveFile _mimetype() {
    return ArchiveFile.noCompress(
      'mimetype',
      20,
      utf8.encode('application/epub+zip'),
    );
  }

  /// Recursively writes [chapter] and its subchapters into the [archive].
  void _writeChapter(
    Archive archive,
    EpubChapter chapter,
    Set<String> fileNameSet,
  ) {
    chapter.lang ??= book.language;
    final fileHref = chapter.manifestItem.href;
    if (!fileNameSet.contains(fileHref)) {
      archive.addFile(ArchiveFile.string(chapter.archpath, chapter.html));
      fileNameSet.add(fileHref);
    }

    for (var subChapter in chapter.children) {
      _writeChapter(archive, subChapter, fileNameSet);
    }
  }

  /// Serializes an [xml.XmlBuilder] document into an UTF-8 [ArchiveFile].
  ArchiveFile _xmlFile(String name, xml.XmlBuilder builder) {
    final bytes = utf8.encode(
      builder.buildDocument().toXmlString(pretty: pretty),
    );
    return ArchiveFile(name, bytes.length, bytes);
  }

  /// Registers the default CSS stylesheet in the book manifest.
  void _manifestCss() {
    final css = ManifestItem(
      id: 'css',
      href: EpubDefs.cssHref,
      mediaType: 'text/css',
    );
    book.manifest.add(css);
  }

  /// Generates the cover image and title page archive entries if a cover image is present.
  List<ArchiveFile> _addCoverImage() {
    final coverImage = book.coverImage;
    if (coverImage == null) return [];
    final coverManifestItem = ManifestItem(
      id: 'cover-image',
      href: EpubDefs.coverHref(coverImage.type.extension),
      mediaType: coverImage.type.mimeType,
      properties: 'cover-image',
    );

    final coverPageManifestItem = ManifestItem(
      id: 'cover-image-page',
      href: EpubDefs.textHref('00-title'),
      mediaType: 'application/xhtml+xml',
    );

    book.spine.add(SpineItem(idref: coverPageManifestItem.id));

    book.manifest.add(coverManifestItem);

    book.manifest.add(coverPageManifestItem);

    return [
      ArchiveFile.bytes(
        EpubDefs.coverArchPath(coverImage.type.extension),
        coverImage.bytes,
      ),
      ArchiveFile.string(
        EpubDefs.textArchPath('00-title'),
        EpubDefs.bodyToXhtml(
          title: book.title,
          lang: book.language,
          body:
              '''<img src="../${coverManifestItem.href}" alt="Cover image"/>
          ${book.authors.map((author) => '<h2>$author</h2>').join()}
          ''',
        ),
      ),
    ];
  }
}
