#if ISO_18004
    public import ISO_18004
    public import SVG

    extension SVG {
        public struct Plate: Sendable, Hashable {
            public let symbol: ISO.`18004`.Symbol

            public init(_ symbol: ISO.`18004`.Symbol) {
                self.symbol = symbol
            }
        }
    }

    extension SVG.Plate: SVG.View {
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
                SVG.rect(x: 0, y: 0, width: .quantized(Double(symbol.extent)), height: .quantized(Double(symbol.extent)))
                    .attribute("fill", "#fff")
                SVG.Element(tag: SVG.path.tagName)
                    .d(SVG.Code(symbol).d)
                    .attribute("fill", "#000")
            }
            .attribute("shape-rendering", "crispEdges")
            .attribute("aria-hidden", "true")
            .attribute("focusable", "false")
        }
    }
#endif
