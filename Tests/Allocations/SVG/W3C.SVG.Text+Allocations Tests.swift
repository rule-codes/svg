#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import SVG
    import Testing
    import W3C_SVG

    extension Allocations {
        @Test
        func `A text element allocates nothing for its content`() {
            let view = SVG.Empty()
            let text = W3C.SVG.Text.Text()
            let span = W3C.SVG.Text.TSpan()
            let path = W3C.SVG.Text.Path()
            Self.record("W3C.SVG.Text.Text.body", expected: 0) { Benchmark.consume(text.body) }
            Self.record("W3C.SVG.Text.Text.callAsFunction(_:)", expected: 0) { Benchmark.consume(text.callAsFunction { view }) }
            Self.record("W3C.SVG.Text.TSpan.body", expected: 0) { Benchmark.consume(span.body) }
            Self.record("W3C.SVG.Text.TSpan.callAsFunction(_:)", expected: 0) { Benchmark.consume(span.callAsFunction { view }) }
            Self.record("W3C.SVG.Text.Path.body", expected: 0) { Benchmark.consume(path.body) }
            Self.record("W3C.SVG.Text.Path.callAsFunction(_:)", expected: 0) { Benchmark.consume(path.callAsFunction { view }) }
        }
    }
#endif
