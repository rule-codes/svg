#if ISO_18004
    public import ISO_18004
    public import SVG

    extension SVG {
        public struct Code: Sendable, Hashable {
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
                SVG.Element(tag: SVG.path.tagName)
                    .d(self.d)
                    .attribute("shape-rendering", "crispEdges")
            }
        }
    }

    extension SVG.Code {
        var d: String {
            var result = ""
            let quiet = ISO.`18004`.Symbol.quiet
            result.reserveCapacity(symbol.size * (symbol.size + 1) / 2 * "M180 180h177v1h-177z".utf8.count)
            for (row, line) in symbol.modules.enumerated() {
                var column = 0
                while column < line.count {
                    guard line[column] else {
                        column += 1
                        continue
                    }
                    let start = column
                    while column < line.count, line[column] { column += 1 }
                    let run = String(column - start)
                    result += "M"
                    result += String(start + quiet)
                    result += " "
                    result += String(row + quiet)
                    result += "h"
                    result += run
                    result += "v1h-"
                    result += run
                    result += "z"
                }
            }
            return result
        }
    }
#endif
