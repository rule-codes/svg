#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import SVG
    import Testing

    extension Allocations {
        @Test
        func `an erased view keeps one closure`() {
            let view = SVG.Empty()
            Self.record("SVG.Erased.init(_: T)", expected: 1) {
                Benchmark.consume(SVG.Erased(view))
            }
            Self.record("SVG.Erased.init(_: () -> Content)", expected: 1) {
                Benchmark.consume(SVG.Erased { view })
            }
        }

        @Test
        func `a short number attribute makes no allocation`() {
            let view = SVG.Empty()
            let length = 1.5
            Self.record("SVG.View.pathLength(_:)", expected: 0) {
                Benchmark.consume(view.pathLength(length))
            }
            Self.record("SVG.View.strokeMiterlimit(_:)", expected: 0) {
                Benchmark.consume(view.strokeMiterlimit(length))
            }
        }
    }
#endif
