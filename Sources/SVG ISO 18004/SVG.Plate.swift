#if ISO_18004
    public import ISO_18004
    public import SVG

    extension SVG {
        /// A QR code symbol drawn dark on a light plate, for a page whose own background may be dark.
        ///
        /// A reader finds a QR code by the contrast between its dark modules and the light quiet
        /// zone around them, so a symbol shown on a dark page must paint its light modules and quiet
        /// zone too. The plate is a white rectangle over the whole `viewBox`, under the black path.
        ///
        /// The drawing is decoration: it is `aria-hidden` and not focusable, so the element that
        /// holds it gives the label.
        public struct Plate: Sendable, Hashable {
            /// The symbol to draw.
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
                SVG.path(d: symbol.d)
                    .attribute("fill", "#000")
            }
            .attribute("shape-rendering", "crispEdges")
            .attribute("aria-hidden", "true")
            .attribute("focusable", "false")
        }
    }

    extension ISO.`18004`.Symbol {
        /// The symbol on a light plate.
        public var plate: SVG.Plate { SVG.Plate(self) }

        @available(*, deprecated, renamed: "SVG.Plate")
        public typealias Plate = SVG.Plate
    }
#endif
