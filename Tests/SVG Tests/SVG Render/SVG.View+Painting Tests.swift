import Byte
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite
struct `Painting Tests` {

    enum Name: String {
        case glyph
        case leaf
    }

    static var shape: SVG.Element<SVG.Empty> { SVG.Element(tag: "path") { SVG.Empty() } }

    @Test
    func `fill and stroke take a typed paint`() {
        #expect(render(Self.shape.fill(.none)).contains(#"fill="none""#))
        #expect(render(Self.shape.fill(.server(id: "leaf"))).contains(#"fill="url(#leaf)""#))
        #expect(render(Self.shape.stroke(.currentColor)).contains(#"stroke="currentColor""#))
    }

    @Test
    func `line caps, joins and rules take their own types`() {
        let drawn = render(Self.shape.strokeLinecap(.round).strokeLinejoin(.round).fillRule(.evenodd).clipRule(.evenodd))
        #expect(drawn.contains(#"stroke-linecap="round""#))
        #expect(drawn.contains(#"stroke-linejoin="round""#))
        #expect(drawn.contains(#"fill-rule="evenodd""#))
        #expect(drawn.contains(#"clip-rule="evenodd""#))
    }

    @Test
    func `a clip path is named by its id`() {
        #expect(render(Self.shape.clipPath(id: "tile")).contains(#"clip-path="url(#tile)""#))
    }

    @Test
    func `typed names become the class attribute`() {
        #expect(render(Self.shape.class(Name.glyph, .leaf)).contains(#"class="glyph leaf""#))
    }
}

extension `Painting Tests` {
    @Test
    func `a geometry attribute takes a number literal, whole or not`() {
        let drawn = render(Self.shape.rx(2.5).cx(11).x1(0.5))
        #expect(drawn.contains(#"rx="2.5""#))
        #expect(drawn.contains(#"cx="11""#))
        #expect(drawn.contains(#"x1="0.5""#))
    }

    @Test
    func `a gradient stop takes a typed colour`() {
        #expect(render(Self.shape.stopColor(.hex("b2334f"))).contains(##"stop-color="#b2334f""##))
    }
}

extension `Painting Tests` {
    @Test
    func `opacities, widths and dashes take literals of their standard types`() {
        let drawn = render(
            Self.shape.opacity(0.5).fillOpacity(.percentage(80)).strokeOpacity(1)
                .strokeWidth(.percentage(2)).strokeDashoffset(4).strokeDasharray([5, 3])
        )
        #expect(drawn.contains(#"opacity="0.5""#))
        #expect(drawn.contains(#"fill-opacity="0.8""#))
        #expect(drawn.contains(#"stroke-opacity="1""#))
        #expect(drawn.contains(#"stroke-width="2%""#))
        #expect(drawn.contains(#"stroke-dashoffset="4""#))
        #expect(drawn.contains(#"stroke-dasharray="5 3""#))
        #expect(render(Self.shape.strokeDasharray(.none)).contains(#"stroke-dasharray="none""#))
    }

    @Test
    func `a transform takes a list of typed functions`() {
        let drawn = render(Self.shape.transform([.translate(x: 10, y: 20), .rotate(angle: 45, cx: 5, cy: 5)]))
        #expect(drawn.contains(#"transform="translate(10 20) rotate(45 5 5)""#))
    }

    @Test
    func `font and text attributes take their standard types`() {
        let drawn = render(
            Self.shape.fontFamily(["Inter", .sansSerif]).fontSize(14).fontWeight(600).fontStyle(.italic)
                .textAnchor(.middle).dominantBaseline(.central)
        )
        #expect(drawn.contains(#"font-family="Inter, sans-serif""#))
        #expect(drawn.contains(#"font-size="14""#))
        #expect(drawn.contains(#"font-weight="600""#))
        #expect(drawn.contains(#"font-style="italic""#))
        #expect(drawn.contains(#"text-anchor="middle""#))
        #expect(drawn.contains(#"dominant-baseline="central""#))
    }

    @Test
    func `masks, filters and markers are named by their id`() {
        let drawn = render(Self.shape.mask(id: "m").filter(id: "f").markerStart(id: "a").markerMid(id: "b").markerEnd(id: "c"))
        #expect(drawn.contains(#"mask="url(#m)""#))
        #expect(drawn.contains(#"filter="url(#f)""#))
        #expect(drawn.contains(#"marker-start="url(#a)""#))
        #expect(drawn.contains(#"marker-mid="url(#b)""#))
        #expect(drawn.contains(#"marker-end="url(#c)""#))
    }

    @Test
    func `a gradient stop writes its typed offset, colour and opacity`() {
        let drawn = render(W3C.SVG.`2`.Paint.Stop(offset: .percentage(25), stopColor: .named("red"), stopOpacity: 0.5))
        #expect(drawn.contains(#"offset="0.25""#))
        #expect(drawn.contains(#"stop-color="red""#))
        #expect(drawn.contains(#"stop-opacity="0.5""#))
    }
}
