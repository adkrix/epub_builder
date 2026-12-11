## 0.3.4

- Added standalone `example/epub_builder.dart` for pub.dev example tab and full package scoring.
- Simplified `ManifestItem.attributes` map initialization using null-aware elements.

## 0.3.3

- Added comprehensive `dartdoc` API documentation across all public libraries, classes, enums, and methods.
- Improved pub.dev documentation score.

## 0.3.2

* Replaced `namespaceUris` with explicit `xmlns` attributes in XML builders to ensure full compatibility with both `xml` 6.x and 7.x without deprecation warnings.


## 0.3.1

- Widened `xml` dependency constraint to `>=6.6.1 <8.0.0` to maintain compatibility with packages still relying on `xml` 6.x.

## 0.3.0
- Breaking: Fixed typo in ImageMimeType enum (html renamed to webp).
- Added legacy EPUB 2 navigation (EPUB/toc.ncx) via NcxBuilder for better compatibility with older e-readers (e.g., PocketBook / Adobe RMSDK).
- Added EPUB Accessibility metadata (schema:accessMode, schema:accessModeSufficient, schema:accessibilityFeature, schema:accessibilityHazard, schema:accessibilitySummary) to package.opf.
- Added xml:lang to <package> and lang / xml:lang attributes to all XHTML content documents and nav.xhtml.
- Added role="doc-toc" attribute to navigation <nav> element in nav.xhtml.
- Updated xml dependency to ^7.0.0 and migrated XmlBuilder calls from deprecated namespaces to namespaceUris.

## 0.2.3

- Fix invalid XHTML (self-closing `<link/>`) — корректное открытие на PocketBook.
- Escape `title` in `bodyToXhtml` via `HtmlEscape`.
- Use `pub-identifier` for `dc:identifier` / `unique-identifier` (valid NCName).
- Remove `toc="ncx"` from `<spine>` (NCX is not generated).
- Cover page: `title = book.title` (no empty `<title>`).
- Rename `_anifestCss` → `_manifestCss`.

## 0.2.2
- fix ImageMimeType; add docs
- 
## 0.2.1
fix dependencies

## 0.2.0
Add metadata fields:
- identifier
- language
- description
- published

## 0.1.1
- update reference information

## 0.1.0
- Initial version.
- bais functionality
- book authors
- book title
- list of chapters like title and html body content objects
- cover image (optional)
- anchors in chapter (optional)

