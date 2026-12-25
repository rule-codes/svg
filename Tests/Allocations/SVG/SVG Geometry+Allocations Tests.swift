#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import SVG
    import Testing
    import W3C_SVG

    extension Allocations {
        @Test
        func `The body of a shape of the geometry`() throws {
            let circle = try W3C.SVG.SVGGeometry.Circle(cx: 1, cy: 2, r: W3C.SVG.SVGGeometry.Radius(3))
            let ellipse = try W3C.SVG.SVGGeometry.Ellipse(cx: 1, cy: 2, rx: W3C.SVG.SVGGeometry.Width(4), ry: W3C.SVG.SVGGeometry.Height(3))
            let polygon = W3C.SVG.SVGGeometry.Polygon((0, 0), (4, 0), (0, 3))
            Self.record("Geometry<Double, W3C.SVG.Space>.Circle.body", expected: 0) { Benchmark.consume(circle.body) }
            Self.record("Geometry<Double, W3C.SVG.Space>.Ellipse.body", expected: 0) { Benchmark.consume(ellipse.body) }
            Self.record("Geometry<Double, W3C.SVG.Space>.Polygon.body", expected: 0) { Benchmark.consume(polygon.body) }
        }

        @Test
        func `The body of a shape in its context`() throws {
            let circle = W3C.SVG.Context.Circle(try .init(cx: 1, cy: 2, r: W3C.SVG.SVGGeometry.Radius(3)))
            let ellipse = W3C.SVG.Context.Ellipse(
                try .init(cx: 1, cy: 2, rx: W3C.SVG.SVGGeometry.Width(4), ry: W3C.SVG.SVGGeometry.Height(3))
            )
            let polygon = W3C.SVG.Context.Polygon(.init((0, 0), (4, 0), (0, 3)))
            let segment = W3C.SVG.Context.Segment(.init(start: .init(x: 1, y: 2), end: .init(x: 3, y: 4)))
            let path = W3C.SVG.Context.Path(.init(subpaths: []))
            Self.record("W3C.SVG.Context.Circle.body", expected: 0) { Benchmark.consume(circle.body) }
            Self.record("W3C.SVG.Context.Ellipse.body", expected: 0) { Benchmark.consume(ellipse.body) }
            Self.record("W3C.SVG.Context.Polygon.body", expected: 0) { Benchmark.consume(polygon.body) }
            Self.record("W3C.SVG.Context.Segment.body", expected: 0) { Benchmark.consume(segment.body) }
            Self.record("W3C.SVG.Context.Path.body", expected: 0) { Benchmark.consume(path.body) }
        }

        @Test
        func `A shape around its content`() {
            let rectangle = W3C.SVG.SVGGeometry.Rectangle(x: 1, y: 2, width: 3, height: 4)
            let polygon = W3C.SVG.SVGGeometry.Polygon((10.5, 10.5), (40.5, 10.5), (10.5, 30.5))
            Self.record("W3C.SVG.SVGGeometry.Rectangle.callAsFunction(_:)", expected: 0) {
                Benchmark.consume(rectangle.callAsFunction { SVG.Empty() })
            }
            Self.record("W3C.SVG.SVGGeometry.Polygon.callAsFunction(_:)", expected: 1) {
                Benchmark.consume(polygon.callAsFunction { SVG.Empty() })
            }
        }
    }
#endif
