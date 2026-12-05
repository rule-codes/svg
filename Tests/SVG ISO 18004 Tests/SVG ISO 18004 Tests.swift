#if ISO_18004
    import ISO_18004
    import SVG_ISO_18004
    import Testing

    @Suite
    struct `SVG ISO 18004 Tests` {

        static func symbol(_ text: String, version: Int? = nil) throws -> ISO.`18004`.Symbol {
            try #require(
                ISO.`18004`.Symbol(
                    Array(text.utf8),
                    level: .medium,
                    version: version.flatMap { ISO.`18004`.Version(Cardinal(UInt(exactly: $0) ?? .max)) }
                )
            )
        }

        /// The runs of the one path, as (x, y, length) in module units.
        static func runs(_ rendered: String) throws -> [(x: Int, y: Int, length: Int)] {
            let start = try #require(rendered.ranges(of: " d=\"").first).upperBound
            let end = try #require(rendered[start...].firstIndex(of: "\""))
            return try rendered[start..<end].split(separator: "z").map { run in
                let numbers = run.split(whereSeparator: { "Mhv ".contains($0) }).compactMap { Int($0) }
                try #require(numbers.count == 5)
                #expect(numbers[3] == 1)
                #expect(numbers[4] == -numbers[2])
                return (numbers[0], numbers[1], numbers[2])
            }
        }

        @Test
        func `A small symbol renders as one path in a standalone SVG document`() throws {
            let rendered = String(try Self.symbol("HELLO"))
            #expect(rendered.hasPrefix("<svg"))
            #expect(rendered.contains("xmlns=\"http://www.w3.org/2000/svg\""))
            #expect(rendered.ranges(of: "<path").count == 1)
            #expect(rendered.contains("shape-rendering=\"crispEdges\""))
            #expect(!rendered.contains("width=\""))
            #expect(rendered.hasSuffix("</svg>"))
            // The top-left finder pattern: seven dark modules on the first row of the symbol,
            // which starts after the quiet zone.
            #expect(rendered.contains(" d=\"M4 4h7v1h-7z"))
        }

        @Test
        func `The viewBox covers the symbol and the quiet zone of four modules`() throws {
            let symbol = try Self.symbol("HELLO")
            #expect(symbol.version.number == 1)
            #expect(String(symbol).contains("viewBox=\"0 0 29 29\""))
        }

        @Test(arguments: [1, 2, 7, 10, 40])
        func `The module count matches the symbol's version`(_ number: Int) throws {
            let symbol = try Self.symbol("HELLO", version: number)
            let size = number * 4 + 17
            #expect(symbol.version.number == number)
            #expect(symbol.modules.count == size)
            #expect(symbol.modules.allSatisfy { $0.count == size })

            let rendered = String(symbol)
            #expect(rendered.contains("viewBox=\"0 0 \(size + 8) \(size + 8)\""))

            let runs = try Self.runs(rendered)
            #expect(runs.reduce(0) { $0 + $1.length } == symbol.modules.joined().count(where: \.self))
            #expect(runs.allSatisfy { (4..<size + 4).contains($0.y) })
            #expect(runs.allSatisfy { $0.x >= 4 && $0.x + $0.length <= size + 4 })

            var drawn = [[Bool]](repeating: [Bool](repeating: false, count: size), count: size)
            for run in runs {
                for x in run.x..<run.x + run.length { drawn[run.y - 4][x - 4] = true }
            }
            #expect(drawn == symbol.modules)
        }

        @Test
        func `The plate paints a white rectangle under the black modules`() throws {
            let symbol = try Self.symbol("HELLO")
            let rendered = String(symbol.plate)
            #expect(rendered.hasPrefix("<svg"))
            #expect(rendered.contains("aria-hidden=\"true\""))
            #expect(rendered.contains("focusable=\"false\""))
            #expect(rendered.contains("shape-rendering=\"crispEdges\""))
            let plate = try #require(rendered.ranges(of: "<rect").first)
            let modules = try #require(rendered.ranges(of: "<path").first)
            #expect(plate.lowerBound < modules.lowerBound)
            #expect(try #require(rendered.ranges(of: "aria-hidden").first).lowerBound < plate.lowerBound)
            #expect(rendered.contains("width=\"29\""))
            #expect(rendered.contains("fill=\"#fff\""))
            #expect(rendered.contains("fill=\"#000\""))
            #expect(rendered.contains(" d=\"M4 4h7v1h-7z"))
        }
    }
#endif
