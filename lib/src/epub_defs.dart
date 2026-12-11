import 'dart:convert';
import 'dart:math' as math;

/// Main EPUB constants, paths, and XHTML formatting helpers.
class EpubDefs {
  /// Open Packaging Format namespace URI.
  static const opfNS = 'http://www.idpf.org/2007/opf';

  /// Container XML file path inside the EPUB archive.
  static const containerPath = 'META-INF/container.xml';

  /// Content root directory name inside the EPUB archive.
  static const root = 'EPUB';

  /// Full archive path to the OPF package document.
  static const opfArchPath = '$root/package.opf';

  /// Relative href to the EPUB 3 navigation document.
  static const navHref = 'nav.xhtml';

  /// Relative href to the EPUB 2 NCX navigation document.
  static const ncxHref = 'toc.ncx';

  /// Relative href to the default stylesheet.
  static const cssHref = 'styles.css';

  /// Returns the relative href for a chapter XHTML file with the given [base] name.
  static String textHref(String base) => 'xhtml/$base.xhtml';

  /// Returns the relative href for an image at [path].
  static String imageHref(String path) => 'images/$path';

  /// Returns the relative href for the cover image with the given [extension].
  static String coverHref(String extension) => imageHref('cover.$extension');

  /// Full archive path to the EPUB 3 navigation document.
  static const navArchPath = '$root/$navHref';

  /// Full archive path to the EPUB 2 NCX document.
  static const ncxArchPath = '$root/$ncxHref';

  /// Full archive path to the stylesheet.
  static const cssArchPath = '$root/$cssHref';

  /// Full archive path for a chapter XHTML file with the given [base] name.
  static String textArchPath(String base) => '$root/${textHref(base)}';

  /// Full archive path for an image at [path].
  static String imageArchPath(String path) => '$root/${imageHref(path)}';

  /// Full archive path for the cover image with the given [extension].
  static String coverArchPath(String extension) =>
      '$root/${coverHref(extension)}';

  /// Default XML content for `META-INF/container.xml`.
  static const containerContent =
      '''<?xml version="1.0" encoding="UTF-8"?>
<container xmlns="urn:oasis:names:tc:opendocument:xmlns:container" version="1.0">
   <rootfiles>
      <rootfile full-path="$opfArchPath" media-type="application/oebps-package+xml"/>
   </rootfiles>
</container>''';

  /// Calculates the minimum digit width needed to zero-pad [length] items.
  static int padNum(int length) => (math.log(length) / math.ln10).ceil();

  /// Formats a zero-padded chapter file base name from [index] and [width].
  static String chapterName(int index, int width) =>
      '$index'.padLeft(width, '0');

  /// Converts plain multiline [text] into HTML `<p>` paragraphs.
  static String textToBodyHtml(String text) {
    return text
        .split('\n')
        .map((line) => '<p>${HtmlEscape().convert(line.trim())}</p>')
        .join('\n\n');
  }

  /// Wraps HTML [body] content and [title] into a complete valid XHTML 1.1/EPUB 3 document.
  static String bodyToXhtml({
    required String title,
    required String body,
    String? id,
    String? lang,
  }) {
    final safeTitle = const HtmlEscape().convert(title);
    final idAttr = id != null ? ' id="$id"' : '';
    final langAttr = (lang != null && lang.trim().isNotEmpty)
        ? ' lang="${const HtmlEscape().convert(lang.trim())}" xml:lang="${const HtmlEscape().convert(lang.trim())}"'
        : '';
    return '''<?xml version="1.0" encoding="utf-8"?>
<html xmlns="http://www.w3.org/1999/xhtml"$langAttr>
  <head>
  <meta charset="utf-8"/>
  <title>$safeTitle</title>
  <link rel="stylesheet" href="../$cssHref"/>
</head>
<body>
  <h1$idAttr>$safeTitle</h1>
  $body
</body>
</html>
''';
  }
}
