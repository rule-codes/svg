#if ISO_18004
    public import ISO_18004
    public import SVG

    extension ISO.`18004`.Symbol: @retroactive SVG.View {
        /// The symbol as a standalone SVG document.
        ///
        /// One `path` holds every dark module, and the `viewBox` is in module units:
        /// the symbol's ``size`` plus the ``quiet`` zone on each side, so the drawing
        /// scales to any size without blur. Light modules and the quiet zone are not painted.
        public var body: some SVG.View {
            SVG.Document(
                svg(
                    viewBox: .init(
                        minX: 0,
                        minY: 0,
                        width: .quantized(Double(extent)),
                        height: .quantized(Double(extent))
                    )
                )
            ) {
                SVG.path(d: self.d)
                    .attribute("shape-rendering", "crispEdges")
            }
        }
    }

    extension ISO.`18004`.Symbol {
        /// The path data of the dark modules, in module units, offset by the quiet zone.
        ///
        /// Each horizontal run of dark modules is one closed unit-high rectangle.
        var d: String {
            var result = ""
            for (row, line) in modules.enumerated() {
                var column = 0
                while column < line.count {
                    guard line[column] else {
                        column += 1
                        continue
                    }
                    let start = column
                    while column < line.count, line[column] { column += 1 }
                    let run = column - start
                    result += "M\(start + Self.quiet) \(row + Self.quiet)h\(run)v1h-\(run)z"
                }
            }
            return result
        }
    }
#endif
