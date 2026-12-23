import Byte
import IETF_RFC_3987
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite
struct `Vocabulary Tests` {

    @Test
    func `a drop shadow filter writes its region and primitives`() {
        let drawn = render(
            W3C.SVG.`2`.Filters.Filter(id: "shadow", x: .percentage(-10), width: .percentage(120)) {
                W3C.SVG.`2`.Filters.GaussianBlur(in: .sourceAlpha, stdDeviation: 3, result: "blur")
                W3C.SVG.`2`.Filters.Offset(in: "blur", dx: 2, dy: 2, result: "moved")
                W3C.SVG.`2`.Filters.Merge {
                    W3C.SVG.`2`.Filters.MergeNode(in: "moved")
                    W3C.SVG.`2`.Filters.MergeNode(in: .sourceGraphic)
                }
            }
        )
        #expect(drawn.hasPrefix("<filter "))
        #expect(drawn.contains(#"id="shadow""#))
        #expect(drawn.contains(#"x="-10%""#))
        #expect(drawn.contains(#"width="120%""#))
        #expect(drawn.contains("<feGaussianBlur "))
        #expect(drawn.contains(#"in="SourceAlpha""#))
        #expect(drawn.contains(#"stdDeviation="3""#))
        #expect(drawn.contains(#"result="blur""#))
        #expect(drawn.contains(#"<feMergeNode in="SourceGraphic"></feMergeNode>"#))
        #expect(drawn.hasSuffix("</feMerge></filter>"))
    }

    @Test
    func `a component transfer holds one function per channel`() {
        let drawn = render(
            W3C.SVG.`2`.Filters.ComponentTransfer {
                W3C.SVG.`2`.Filters.FuncR(type: .table, tableValues: [0, 0.5, 1])
                W3C.SVG.`2`.Filters.FuncA(type: .linear, slope: 0.5)
            }
        )
        #expect(drawn.contains(#"<feFuncR "#))
        #expect(drawn.contains(#"tableValues="0 0.5 1""#))
        #expect(drawn.contains(#"type="table""#))
        #expect(drawn.contains(#"<feFuncA "#))
        #expect(drawn.contains(#"slope="0.5""#))
    }

    @Test
    func `a composite writes its operator and coefficients`() {
        let drawn = render(
            W3C.SVG.`2`.Filters.Composite(in: .sourceGraphic, in2: "noise", operator: .arithmetic, k2: 1, k3: 0.25)
        )
        #expect(drawn.contains(#"operator="arithmetic""#))
        #expect(drawn.contains(#"in2="noise""#))
        #expect(drawn.contains(#"k3="0.25""#))
        #expect(!drawn.contains("k1="))
    }

    @Test
    func `an animation writes its timing and values`() {
        let drawn = render(
            W3C.SVG.`2`.Animation.Animate(
                attributeName: "r",
                dur: .seconds(2),
                repeatCount: .indefinite,
                fill: .freeze,
                calcMode: .spline,
                values: "4;8;4",
                keyTimes: [0, 0.5, 1],
                keySplines: [.init(0.42, 0, 0.58, 1), .init(0.42, 0, 0.58, 1)]
            )
        )
        #expect(drawn.hasPrefix("<animate "))
        #expect(drawn.contains(#"attributeName="r""#))
        #expect(drawn.contains(#"dur="2s""#))
        #expect(drawn.contains(#"repeatCount="indefinite""#))
        #expect(drawn.contains(#"fill="freeze""#))
        #expect(drawn.contains(#"values="4;8;4""#))
        #expect(drawn.contains(#"keyTimes="0;0.5;1""#))
        #expect(drawn.contains(#"keySplines="0.42 0 0.58 1;0.42 0 0.58 1""#))
    }

    @Test
    func `a motion follows the path its mpath names`() throws {
        let track = try IETF.RFC.`3987`.IRI.Reference("#track")
        let drawn = render(
            W3C.SVG.`2`.Animation.Motion(rotate: .auto, dur: .seconds(4)) {
                W3C.SVG.`2`.Animation.MPath(href: track)
            }
        )
        #expect(drawn.contains(#"rotate="auto""#))
        #expect(drawn.contains(##"<mpath href="#track"></mpath>"##))
    }

    @Test
    func `a motion path is written as path data`() throws {
        let path = try W3C.SVG.`2`.Paths.Path.Parser.parse("M 0 0 L 10 10")
        let drawn = render(W3C.SVG.`2`.Animation.Motion(path: path, dur: .seconds(4)))
        #expect(drawn.contains(#"path="M0,0 L10,10""#))
    }

    @Test
    func `a transform animation and a set write their own attributes`() {
        let turn = render(
            W3C.SVG.`2`.Animation.Transform(attributeName: "transform", type: .rotate, dur: .seconds(1), from: "0 50 50", to: "360 50 50")
        )
        #expect(turn.contains(#"type="rotate""#))
        #expect(turn.contains(#"from="0 50 50""#))
        let set = render(W3C.SVG.`2`.Animation.Set(attributeName: "visibility", to: "hidden", begin: "click"))
        #expect(set.contains(#"to="hidden""#))
        #expect(set.contains(#"begin="click""#))
    }

    @Test
    func `the presentation properties write their values`() {
        let drawn = render(
            SVG.Element(tag: "text") { SVG.Empty() }
                .paintOrder(.init(.stroke))
                .letterSpacing(.length(.em(0.1)))
                .textDecoration(.underline)
                .fontVariant(.smallCaps)
                .pointerEvents(.none)
                .cursor(.pointer)
                .mixBlendMode(.multiply)
                .isolation(.isolate)
                .display(.none)
                .visibility(.hidden)
                .shapeRendering(.crispEdges)
                .color(.named("red"))
        )
        #expect(drawn.contains(#"paint-order="stroke""#))
        #expect(drawn.contains(#"letter-spacing="0.1em""#))
        #expect(drawn.contains(#"text-decoration="underline""#))
        #expect(drawn.contains(#"font-variant="small-caps""#))
        #expect(drawn.contains(#"pointer-events="none""#))
        #expect(drawn.contains(#"cursor="pointer""#))
        #expect(drawn.contains(#"mix-blend-mode="multiply""#))
        #expect(drawn.contains(#"isolation="isolate""#))
        #expect(drawn.contains(#"display="none""#))
        #expect(drawn.contains(#"visibility="hidden""#))
        #expect(drawn.contains(#"shape-rendering="crispEdges""#))
        #expect(drawn.contains(#"color="red""#))
    }

    @Test
    func `the remaining properties and accessibility attributes write their values`() {
        let drawn = render(
            SVG.Element(tag: "text") { SVG.Empty() }
                .xmlns("http://www.w3.org/2000/svg")
                .xlinkHref("#a")
                .textRendering(.geometricPrecision)
                .imageRendering(.pixelated)
                .stopOpacity(0.5)
                .floodColor(.named("red"))
                .floodOpacity(0.25)
                .lightingColor(.named("white"))
                .wordSpacing(.length(.em(0.5)))
                .ariaLabelledby("a", "b")
                .ariaDescription("A rising line")
                .ariaRoledescription("chart")
        )
        let attributes = [
            #"aria-roledescription="chart""#, #"aria-description="A rising line""#, #"aria-labelledby="a b""#, #"word-spacing="0.5em""#,
            #"lighting-color="white""#, #"flood-opacity="0.25""#, #"flood-color="red""#, #"stop-opacity="0.5""#, #"image-rendering="pixelated""#,
            #"text-rendering="geometricPrecision""#, ##"xlink:href="#a""##, #"xmlns="http://www.w3.org/2000/svg""#,
        ]
        #expect(drawn == "<text \(attributes.joined(separator: " "))></text>")
    }

    @Test
    func `the accessibility attributes and a plain class are written`() {
        let drawn = render(
            SVG.Element(tag: "svg") { SVG.Empty() }
                .role(.graphicsDocument)
                .ariaLabel("Sales by month")
                .ariaDescribedby("desc", "note")
                .ariaHidden()
                .aria("live", "polite")
                .lang("nl")
                .tabindex(.sequential)
                .class("chart", "wide")
        )
        #expect(drawn.contains(#"role="graphics-document""#))
        #expect(drawn.contains(#"aria-label="Sales by month""#))
        #expect(drawn.contains(#"aria-describedby="desc note""#))
        #expect(drawn.contains(#"aria-hidden="true""#))
        #expect(drawn.contains(#"aria-live="polite""#))
        #expect(drawn.contains(#"lang="nl""#))
        #expect(drawn.contains(#"tabindex="0""#))
        #expect(drawn.contains(#"class="chart wide""#))
    }

    @Test
    func `preserveAspectRatio is typed on the root and on images`() throws {
        let root = render(W3C.SVG.`2`.Document.SVG(preserveAspectRatio: .xMidYMidSlice))
        #expect(root.contains(#"preserveAspectRatio="xMidYMid slice""#))
        let image = render(
            W3C.SVG.`2`.Embedded.Image(href: try IETF.RFC.`3987`.IRI.Reference("a.png"), preserveAspectRatio: .stretch)
        )
        #expect(image.contains(#"preserveAspectRatio="none""#))
    }

    @Test
    func `text writes its rotate, textLength and lengthAdjust fields`() {
        let drawn = render(
            W3C.SVG.`2`.Text.Text(rotate: [0, 15, 30], textLength: 120, lengthAdjust: .spacingAndGlyphs, content: "abc")
        )
        #expect(drawn.contains(#"rotate="0 15 30""#))
        #expect(drawn.contains(#"textLength="120""#))
        #expect(drawn.contains(#"lengthAdjust="spacingAndGlyphs""#))
        let span = render(W3C.SVG.`2`.Text.TSpan(rotate: [90], content: "x"))
        #expect(span.contains(#"rotate="90""#))
    }
}
