#if ISO_18004
    public import ISO_18004
    public import SVG

    extension SVG {
        /// A QR code symbol as a standalone SVG document.
        ///
        /// One `path` holds every dark module, and the `viewBox` is in module units:
        /// the symbol's size plus the quiet zone on each side, so the drawing
        /// scales to any size without blur. Light modules and the quiet zone are not painted.
        public struct Code: Sendable, Hashable {
            /// The symbol to draw.
            public let symbol: ISO.`18004`.Symbol

            public init(_ symbol: ISO.`18004`.Symbol) {
                self.symbol = symbol
            }
        }
    }

    extension SVG.Code: SVG.View {
        public var body: some SVG.View {
            SVG.Document(
                svg(
                    viewBox: .init(
                        minX: 0,
                        minY: 0,
                        width: .quantized(Double(symbol.extent)),
                        height: .quantized(Double(symbol.extent))
                    )
                )
            ) {
                SVG.path(d: self.d)
                    .attribute("shape-rendering", "crispEdges")
            }
        }
    }

    extension SVG.Code {
        /// The path data of the dark modules, in module units, offset by the quiet zone.
        ///
        /// Each horizontal run of dark modules is one closed unit-high rectangle.
        var d: String {
            var result = ""
            let quiet = ISO.`18004`.Symbol.quiet
            for (row, line) in symbol.modules.enumerated() {
                var column = 0
                while column < line.count {
                    guard line[column] else {
                        column += 1
                        continue
                    }
                    let start = column
                    while column < line.count, line[column] { column += 1 }
                    let run = column - start
                    result += "M\(start + quiet) \(row + quiet)h\(run)v1h-\(run)z"
                }
            }
            return result
        }
    }
#endif
