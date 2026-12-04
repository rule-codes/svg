import RFC_3987
import Space_Test_Support
import SVG
import Testing

@Suite
struct `Container Elements Tests` {

    @Test
    func `SVG root element renders correctly`() {
        let svgElement = svg(width: 200, height: 100) {
            SVG.circle(cx: 50, cy: 50, r: 40)
                .fill(.named("red"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains(#"<svg"#))
        #expect(rendered.contains(#"width="200""#))
        #expect(rendered.contains(#"height="100""#))
        #expect(rendered.contains(#"<circle"#))
        #expect(rendered.contains(#"</svg>"#))
    }

    @Test
    func `Group element renders correctly`() {
        let svgElement = SVG.g()
            .transform([.translate(x: 50, y: 50)])

        let rendered = String(svgElement)
        #expect(rendered.contains(#"<g"#))
        #expect(rendered.contains(#"transform="translate(50"#))
        #expect(rendered.contains(#"</g>"#))
    }

    @Test
    func `Group with nested content renders correctly`() {
        let svgElement = SVG.g {
            SVG.circle(cx: 0, cy: 0, r: 25)
                .fill(.named("blue"))
            SVG.rect(x: -10, y: -10, width: 20, height: 20)
                .fill(.named("white"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains(#"<g"#))
        #expect(rendered.contains(#"<circle"#))
        #expect(rendered.contains(#"<rect"#))
        #expect(rendered.contains(#"</g>"#))
    }

    @Test
    func `Nested groups render correctly`() {
        let svgElement = svg(width: 300, height: 200) {
            SVG.g()
                .transform([.scale(x: 2)])
        }

        let rendered = String(svgElement)
        #expect(rendered.contains(#"transform="scale(2)""#))
    }

    @Test
    func `Defs element renders correctly`() {
        let svgElement = svg {
            SVG.defs {
                SVG.linearGradient(id: "myGradient", x1: .percentage(0), y1: .percentage(0), x2: .percentage(100), y2: .percentage(0)) {
                    SVG.stop(offset: .percentage(0), stopColor: .rgb(r: 255, g: 255, b: 0))
                    SVG.stop(offset: .percentage(100), stopColor: .rgb(r: 255, g: 0, b: 0))
                }
            }
            SVG.circle(cx: 50, cy: 50, r: 40)
                .fill(.server(id: "myGradient"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains(#"<defs>"#))
        #expect(rendered.contains(#"<linearGradient"#))
        #expect(rendered.contains(#"id="myGradient""#))
        #expect(rendered.contains(#"<stop"#))
        #expect(rendered.contains(#"</defs>"#))
        #expect(rendered.contains(#"fill="url(#myGradient)""#))
    }

    @Test
    func `Symbol and use elements render correctly`() throws {
        let reference = try IETF.RFC.`3987`.IRI.Reference("#mySymbol")
        let svgElement = svg {
            SVG.defs {
                SVG.symbol(
                    id: "mySymbol",
                    viewBox: W3C.SVG.`2`.Types.View.Box(minX: 0, minY: 0, width: 100, height: 100)
                ) {
                    SVG.circle(cx: 50, cy: 50, r: 40)
                        .fill(.named("green"))
                }
            }
            SVG.use(href: reference, x: 10, y: 10, width: 100, height: 100)
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("<symbol"))
        #expect(rendered.contains("id=\"mySymbol\""))
        #expect(rendered.contains("viewBox=\"0 0 100 100\""))
        #expect(rendered.contains("<use"))
        #expect(rendered.contains("href=\"#mySymbol\""))
        #expect(rendered.contains("x=\"10\""))
        #expect(rendered.contains("y=\"10\""))
    }
}
