import Byte
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite
struct `Descriptive Tests` {

    @Test
    func `a title is the first child of the root, with its text escaped`() {
        let drawn = render(
            W3C.SVG.`2`.Document.SVG(width: 10, height: 10) {
                W3C.SVG.`2`.Document.Title("Tom & Jerry <logo>")
                W3C.SVG.`2`.Document.Description("A cat chasing a mouse")
            }
        )
        let afterRoot = drawn.drop { $0 != ">" }.dropFirst()
        #expect(afterRoot.drop { $0.isWhitespace }.hasPrefix("<title>Tom &amp; Jerry &lt;logo&gt;"))
        #expect(drawn.contains("Tom &amp; Jerry &lt;logo&gt;"))
        #expect(drawn.contains("<desc>"))
        #expect(drawn.contains("A cat chasing a mouse"))
    }

    @Test
    func `metadata holds builder content`() {
        let drawn = render(
            W3C.SVG.`2`.Document.Metadata(id: "meta") {
                SVG.Element(tag: "rdf:RDF") { SVG.Empty() }
            }
        )
        #expect(drawn.contains(#"<metadata id="meta">"#))
        #expect(drawn.contains("<rdf:RDF>"))
        #expect(drawn.contains("</metadata>"))
    }
}

extension `Descriptive Tests` {
    @Test
    func `an element writes its own fields in the same order as the modifiers`() {
        #expect(
            render(W3C.SVG.`2`.Paint.Stop(offset: 0, stopColor: .named("white"), stopOpacity: 1))
                == #"<stop stop-opacity="1" stop-color="white" offset="0"></stop>"#
        )
        #expect(
            render(W3C.SVG.`2`.Document.SVG(width: 10, height: 20))
                == #"<svg height="20" width="10"></svg>"#
        )
    }
}
