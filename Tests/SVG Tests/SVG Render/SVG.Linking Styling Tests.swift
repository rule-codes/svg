import Byte
import IETF_RFC_3987
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite
struct `Markup Tests` {

    @Test
    func `a link holds the drawing it makes clickable`() throws {
        let drawn = render(
            W3C.SVG.`2`.Linking.Anchor(href: try IETF.RFC.`3987`.IRI.Reference("https://rule.codes"), target: "_blank") {
                SVG.Element(tag: "circle") { SVG.Empty() }
            }
        )
        #expect(drawn.hasPrefix("<a "))
        #expect(drawn.contains(#"href="https://rule.codes""#))
        #expect(drawn.contains(#"target="_blank""#))
        #expect(drawn.contains("<circle></circle></a>"))
    }

    @Test
    func `a view writes its id and view box`() {
        let drawn = render(
            W3C.SVG.`2`.Linking.View(id: "zoom", viewBox: .init(minX: 0, minY: 0, width: 10, height: 10))
        )
        #expect(drawn == #"<view viewBox="0 0 10 10" id="zoom"></view>"#)
    }

    @Test
    func `a style sheet is the element's escaped text`() {
        let drawn = render(W3C.SVG.`2`.Styling.Style("g > .leaf { fill: green }", media: "screen"))
        #expect(drawn == #"<style media="screen">g &gt; .leaf { fill: green }</style>"#)
    }

    @Test
    func `a script is written with its text escaped, or empty with an href`() throws {
        #expect(
            render(W3C.SVG.`2`.Scripting.Script("if (a < b && c) {}"))
                == "<script>if (a &lt; b &amp;&amp; c) {}</script>"
        )
        #expect(
            render(W3C.SVG.`2`.Scripting.Script(href: try IETF.RFC.`3987`.IRI.Reference("app.js")))
                == #"<script href="app.js"></script>"#
        )
    }

    @Test
    func `a text path is written camel-cased, with its text and keywords`() throws {
        let drawn = render(
            W3C.SVG.`2`.Text.Path(
                href: try IETF.RFC.`3987`.IRI.Reference("#curve"),
                startOffset: .percentage(50),
                side: .right,
                content: "Along"
            )
        )
        #expect(drawn.hasPrefix("<textPath "))
        #expect(drawn.contains(##"href="#curve""##))
        #expect(drawn.contains(#"startOffset="50%""#))
        #expect(drawn.contains(#"side="right""#))
        #expect(drawn.hasSuffix(">Along</textPath>"))
    }

    @Test
    func `an attribute with an empty value is written with an empty value, as XML requires`() {
        let drawn = render(SVG.Element(tag: "rect") { SVG.Empty() }.attribute("data-empty"))
        #expect(drawn == #"<rect data-empty=""></rect>"#)
    }

    @Test
    func `stroke-miterlimit and vector-effect are written as presentation attributes`() {
        let drawn = render(
            SVG.Element(tag: "path") { SVG.Empty() }
                .strokeMiterlimit(4)
                .vectorEffect(.nonScalingStroke)
        )
        #expect(drawn.contains(#"stroke-miterlimit="4""#))
        #expect(drawn.contains(#"vector-effect="non-scaling-stroke""#))
    }
}
