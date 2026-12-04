import RFC_3987
import Space_Test_Support
import SVG
import Testing

@Suite
struct `Linking and Styling Tests` {

    @Test
    func `A drawing with a style sheet, a link and text along a path`() throws {
        let site = try IETF.RFC.`3987`.IRI.Reference("https://rule.codes")
        let curve = try IETF.RFC.`3987`.IRI.Reference("#curve")
        let drawing = SVG.Document(svg(viewBox: .init(minX: 0, minY: 0, width: 200, height: 100))) {
            SVG.style(".label { font: 12px sans-serif }")
            SVG.defs {
                SVG.path(d: "M10,80 Q100,0 190,80").id("curve")
            }
            SVG.a(href: site) {
                SVG.text {
                    SVG.textPath(href: curve, startOffset: .percentage(50), content: "rule.codes")
                }
                .attribute("class", "label")
            }
            SVG.view(id: "left", viewBox: .init(minX: 0, minY: 0, width: 100, height: 100))
        }

        let rendered = String(drawing)
        #expect(rendered.contains("<style>.label { font: 12px sans-serif }</style>"))
        #expect(rendered.contains(#"<a href="https://rule.codes">"#))
        #expect(rendered.contains(##"<textPath startOffset="50%" href="#curve">rule.codes</textPath>"##))
        #expect(rendered.contains(#"<view viewBox="0 0 100 100" id="left"></view>"#))
    }

    @Test
    func `A script renders with its text escaped`() {
        #expect(String(SVG.script("a < b")) == "<script>a &lt; b</script>")
    }
}
