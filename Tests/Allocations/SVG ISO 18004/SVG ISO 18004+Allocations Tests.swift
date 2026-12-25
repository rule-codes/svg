#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_18004
    import SVG
    import SVG_ISO_18004
    import Testing

    extension Allocations {
        @Test
        func `A symbol drawn as SVG`() throws {
            let symbol = try #require(ISO.`18004`.Symbol(Array("HELLO".utf8), level: .medium))
            let code = SVG.Code(symbol)
            let plate = SVG.Plate(symbol)
            Self.record("ISO.`18004`.Symbol.drawing", expected: 0) { Benchmark.consume(symbol.drawing) }
            Self.record("ISO.`18004`.Symbol.plate", expected: 0) { Benchmark.consume(symbol.plate) }
            Self.record("SVG.Code.init(_:)", expected: 0) { Benchmark.consume(SVG.Code(symbol)) }
            Self.record("SVG.Plate.init(_:)", expected: 0) { Benchmark.consume(SVG.Plate(symbol)) }
            Self.record("SVG.Code.body", expected: 2) { Benchmark.consume(code.body) }
            Self.record("SVG.Plate.body", expected: 5) { Benchmark.consume(plate.body) }
        }
    }
#endif
