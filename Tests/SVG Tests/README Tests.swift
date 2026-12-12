import SVG
import Space
import Testing

@Suite
struct `README Tests` {

    @Test
    func `Overview example`() {
        let logo = svg(width: 200, height: 200) {
            SVG.defs {
                SVG.linearGradient(id: "gradient", x1: .percentage(0), y1: .percentage(0), x2: .percentage(100), y2: .percentage(100)) {
                    SVG.stop(offset: .percentage(0), stopColor: .hex("FF6B6B"))
                    SVG.stop(offset: .percentage(100), stopColor: .hex("4ECDC4"))
                }
            }

            SVG.circle(cx: 100, cy: 100, r: 80)
                .fill(.server(id: "gradient"))
                .stroke(.hex("333"))
                .strokeWidth(2)

            SVG.text(x: 100, y: 105) { "Swift" }
                .fontSize(24)
                .fontFamily([.systemUI, .sansSerif])
                .textAnchor(.middle)
                .fill(.named("white"))
        }

        let svgString = String(logo)
        #expect(svgString.contains("<svg"))
        #expect(svgString.contains("width=\"200\""))
        #expect(svgString.contains("height=\"200\""))
        #expect(svgString.contains("linearGradient"))
        #expect(svgString.contains("gradient"))
        #expect(svgString.contains("circle"))
        #expect(svgString.contains("text"))
    }

    @Test
    func `Literal shapes build inside the drawing without try`() {
        let drawing = svg(width: 20, height: 20) {
            SVG.circle(cx: 9, cy: 8, r: 3.5)
            SVG.ellipse(cx: 100, cy: 50, rx: 80, ry: 40)
            SVG.polygon((0, 0), (10, 0), (5, 8))
        }

        let output = String(drawing)
        #expect(output.contains(#"r="3.5""#))
        #expect(output.contains(#"rx="80""#))
        #expect(output.contains(#"points="0,0 10,0 5,8""#))
    }

    @Test
    func `Shapes from values read from outside throw when invalid`() throws {
        let radius: W3C.SVG.`2`.SVGGeometry.Radius = 3.5
        let circle = try SVG.circle(cx: 9, cy: 8, r: radius)
        #expect(String(svg { circle }).contains(#"r="3.5""#))
        let negative: W3C.SVG.`2`.SVGGeometry.Radius = -1
        #expect(throws: Magnitude<Double>.Error.negative) {
            try SVG.circle(cx: 9, cy: 8, r: negative)
        }
        #expect(throws: SVG.polygon.Error.self) {
            try SVG.polygon(coordinates: [(0, 0), (10, 0)])
        }
    }

    @Test
    func `Quick Start example`() {
        let icon = svg(viewBox: .init(minX: 0, minY: 0, width: 24, height: 24)) {
            SVG.path(d: "M12 2L2 7l10 5 10-5-10-5z")
                .fill(.currentColor)
            SVG.path(d: "M2 17l10 5 10-5-10-5z")
                .fill(.currentColor)
                .opacity(0.7)
        }

        let svgString = String(icon)
        #expect(svgString.contains("<svg"))
        #expect(svgString.contains("viewBox=\"0 0 24 24\""))
        #expect(svgString.contains("<path"))
        #expect(svgString.contains("M12 2L2 7l10 5 10-5-10-5z"))
        #expect(svgString.contains("M2 17l10 5 10-5-10-5z"))
        #expect(svgString.contains("fill=\"currentColor\""))
        #expect(svgString.contains("opacity=\"0.7\""))
    }

    @Test
    func `Basic shapes example`() {
        let basicShapes = svg(width: 200, height: 200) {
            SVG.circle(cx: 50, cy: 50, r: 40)
                .fill(.named("red"))
                .stroke(.named("black"))
                .strokeWidth(2)

            SVG.rect(x: 100, y: 10, width: 80, height: 60)
                .rx(5)
                .fill(.named("blue"))
                .opacity(0.5)
        }

        let output = String(basicShapes)
        #expect(output.contains("<svg"))
        #expect(output.contains("<circle"))
        #expect(output.contains("cx=\"50\""))
        #expect(output.contains("cy=\"50\""))
        #expect(output.contains("r=\"40\""))
        #expect(output.contains("fill=\"red\""))
        #expect(output.contains("stroke=\"black\""))
        #expect(output.contains("stroke-width=\"2\""))
        #expect(output.contains("<rect"))
        #expect(output.contains("x=\"100\""))
        #expect(output.contains("y=\"10\""))
        #expect(output.contains("width=\"80\""))
        #expect(output.contains("height=\"60\""))
        #expect(output.contains("rx=\"5\""))
        #expect(output.contains("fill=\"blue\""))
        #expect(output.contains("opacity=\"0.5\""))
    }

    @Test
    func `Gradients example`() {
        let gradientExample = svg(width: 200, height: 200) {
            SVG.defs {
                SVG.linearGradient(id: "myGradient", x1: .percentage(0), y1: .percentage(0), x2: .percentage(100), y2: .percentage(0)) {
                    SVG.stop(offset: .percentage(0), stopColor: .named("red"))
                    SVG.stop(offset: .percentage(100), stopColor: .named("blue"))
                }
            }

            SVG.circle(cx: 100, cy: 100, r: 80)
                .fill(.server(id: "myGradient"))
        }

        let output = String(gradientExample)
        #expect(output.contains("<svg"))
        #expect(output.contains("<defs"))
        #expect(output.contains("linearGradient"))
        #expect(output.contains("id=\"myGradient\""))
        #expect(output.contains("x1=\"0%\""))
        #expect(output.contains("y1=\"0%\""))
        #expect(output.contains("x2=\"100%\""))
        #expect(output.contains("y2=\"0%\""))
        #expect(output.contains("stop"))
        #expect(output.contains("offset=\"0\""))
        #expect(output.contains("stop-color=\"red\""))
        #expect(output.contains("offset=\"1\""))
        #expect(output.contains("stop-color=\"blue\""))
        #expect(output.contains("<circle"))
        #expect(output.contains("fill=\"url(#myGradient)\""))
    }

    @Test
    func `Text elements example`() {
        let textExample = svg(width: 200, height: 100) {
            SVG.text(x: 100, y: 50) { "Hello SVG" }
                .fontSize(24)
                .fontFamily([.systemUI, .sansSerif])
                .textAnchor(.middle)
                .fill(.named("black"))
        }

        let output = String(textExample)
        #expect(output.contains("<svg"))
        #expect(output.contains("width=\"200\""))
        #expect(output.contains("height=\"100\""))
        #expect(output.contains("<text"))
        #expect(output.contains("x=\"100\""))
        #expect(output.contains("y=\"50\""))
        #expect(output.contains("font-size=\"24\""))
        #expect(output.contains("font-family=\"system-ui, sans-serif\""))
        #expect(output.contains("text-anchor=\"middle\""))
        #expect(output.contains("fill=\"black\""))
        #expect(output.contains("Hello SVG"))
    }

    @Test
    func `Testing example`() {
        let logo = svg(width: 100, height: 100) {
            SVG.circle(cx: 50, cy: 50, r: 45)
                .fill(.named("blue"))
        }

        let output = String(logo)
        #expect(output.contains("<svg"))
        #expect(output.contains("width=\"100\""))
        #expect(output.contains("height=\"100\""))
        #expect(output.contains("<circle"))
        #expect(output.contains("cx=\"50\""))
        #expect(output.contains("cy=\"50\""))
        #expect(output.contains("r=\"45\""))
        #expect(output.contains("fill=\"blue\""))
    }
}
