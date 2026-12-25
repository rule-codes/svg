#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import SVG
    import Testing
    import W3C_SVG

    extension Allocations {
        private enum Name: String {
            case glyph
        }

        @Test
        func `A class named by a raw value`() {
            let view = SVG.Empty()
            Self.record("SVG.View.`class`(_: Name)", expected: 1) { Benchmark.consume(view.class(Name.glyph)) }
        }

        @Test
        func `An attribute added to attributes`() {
            let view = SVG.Empty().id("a")
            Self.record("SVG._Attributes.attribute(_:_:)", expected: 1) { Benchmark.consume(view.attribute("x", "1")) }
        }

        @Test
        func `A transfer function around its content`() {
            let function = W3C.SVG.Filters.FuncR(type: .linear, slope: 0.5)
            Self.record("W3C.SVG.Filters.Function.callAsFunction(_:)", expected: 0) {
                Benchmark.consume(function.callAsFunction { SVG.Empty() })
            }
            Self.record("W3C.SVG.Filters.Function.body", expected: 0) { Benchmark.consume(function.body) }
        }

        @Test
        func `A transform attribute keeps its text`() {
            let view = SVG.Empty()
            let list = W3C.SVG.Types.Transform.List([.translate(x: 1.5, y: 1.5)])
            Self.record("SVG.View.transform(_:)", expected: 1) { Benchmark.consume(view.transform(list)) }
        }
    }
#endif
