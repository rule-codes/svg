# svg

Use this package when you want to write SVG images in Swift and render them to text. Start from `svg` for `W3C.SVG.`2`.Document.SVG` and from the element names under `SVG`, such as `SVG.circle` for `W3C.SVG.`2`.Shapes.Circle` and `SVG.feGaussianBlur` for `W3C.SVG.`2`.Filters.GaussianBlur`, and render by passing the element to `String`: with `let circle = try SVG.circle(cx: 50, cy: 50, r: 40)`, `String(svg(width: 100, height: 100) { circle })`. `SVG.circle`, `SVG.ellipse` and `SVG.polygon` throw for a negative radius or fewer than three vertices. If you only need the SVG types without rendering, use svg. If you only need the renderer, use svg-render. To put SVG inside an HTML page, use the InlineSVG view from html. To draw a QR code symbol from iso-18004, enable the `ISO_18004` trait and import `SVG_ISO_18004`: `symbol.drawing` is then an `SVG.Code` view, and `String(symbol.drawing)` gives a standalone SVG document; `symbol.plate` draws it on a light plate.

## Laws

- Rendering to a `String` gives a single line by default. The `pretty` configuration puts each element on its own line, indented by two spaces.
- Attributes are written in the reverse of the order they were given: the last modifier applied comes first, and the element's own arguments come last, also reversed.
- The root `svg` element is written without an xmlns attribute, so a standalone SVG file needs the namespace added.
- A QR code symbol renders as one `path` of its dark modules, one closed rectangle per horizontal run. Light modules and the quiet zone are not painted, so the drawing needs a light background behind it.
- A QR code symbol's `viewBox` is in module units and starts at zero. Its side is the symbol's `extent`: its `size` plus the quiet zone of four modules on each side. The document sets no width or height, so the drawing takes the size its container gives it, without blur.
