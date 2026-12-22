#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import SVG
    import Testing

    extension Allocations {
        @Test
        func `A document around its root`() {
            let root = svg(width: 100, height: 100)
            Self.record("SVG.Document.init(_:_:)", expected: 0) { Benchmark.consume(SVG.Document(root) {}) }
        }

        @Test
        func `The namespace of a document`() {
            Self.record("SVG.Document.namespace", expected: 0) { Benchmark.consume(SVG.Document<SVG.Empty>.namespace) }
        }

        @Test
        func `The body of a document`() {
            let document = SVG.Document(svg(width: 100, height: 100)) {}
            Self.record("SVG.Document.body", expected: 47) { Benchmark.consume(document.body) }
        }
    }
#endif
