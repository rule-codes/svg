import SVG
import Space
import Testing

@Suite
struct `Gradient Tests` {

    @Test
    func `Linear gradient renders correctly`() throws {
        let ellipse = try SVG.ellipse(cx: 200, cy: 70, rx: 85, ry: 55)
        let svgElement = svg {
            SVG.defs {
                SVG.linearGradient(id: "grad1", x1: .percentage(0), y1: .percentage(0), x2: .percentage(100), y2: .percentage(0)) {
                    SVG.stop(offset: .percentage(0), stopColor: .rgb(r: 255, g: 255, b: 0), stopOpacity: 1)
                    SVG.stop(offset: .percentage(100), stopColor: .rgb(r: 255, g: 0, b: 0), stopOpacity: 1)
                }
            }
            ellipse
                .fill(.server(id: "grad1"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("<linearGradient"))
        #expect(rendered.contains("id=\"grad1\""))
        #expect(rendered.contains("x1=\"0%\""))
        #expect(rendered.contains("y1=\"0%\""))
        #expect(rendered.contains("x2=\"100%\""))
        #expect(rendered.contains("y2=\"0%\""))
        #expect(rendered.contains("<stop"))
        #expect(rendered.contains("offset=\"0\""))
        #expect(rendered.contains("stop-color=\"rgb(255, 255, 0)\""))
        #expect(rendered.contains("stop-opacity=\"1\""))
        #expect(rendered.contains("fill=\"url(#grad1)\""))
    }

    @Test
    func `Radial gradient renders correctly`() throws {
        let circle = try SVG.circle(cx: 100, cy: 100, r: 80)
        let svgElement = svg {
            SVG.defs {
                SVG.radialGradient(id: "grad2", cx: .percentage(50), cy: .percentage(50), r: .percentage(50), fx: .percentage(50), fy: .percentage(50)) {
                    SVG.stop(offset: .percentage(0), stopColor: .named("white"))
                    SVG.stop(offset: .percentage(100), stopColor: .named("blue"))
                }
            }
            circle
                .fill(.server(id: "grad2"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("<radialGradient"))
        #expect(rendered.contains("id=\"grad2\""))
        #expect(rendered.contains("cx=\"50%\""))
        #expect(rendered.contains("cy=\"50%\""))
        #expect(rendered.contains("r=\"50%\""))
        #expect(rendered.contains("fx=\"50%\""))
        #expect(rendered.contains("fy=\"50%\""))
        #expect(rendered.contains("stop-color=\"white\""))
        #expect(rendered.contains("stop-color=\"blue\""))
    }

    @Test
    func `Gradient with spread method renders correctly`() {
        let svgElement = SVG.linearGradient(
            id: "spread",
            x1: .percentage(30),
            x2: .percentage(70),
            spreadMethod: .reflect
        ) {
            SVG.stop(offset: .percentage(0), stopColor: .named("red"))
            SVG.stop(offset: .percentage(100), stopColor: .named("blue"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("spreadMethod=\"reflect\""))
    }

    @Test
    func `Gradient transform renders correctly`() {
        let svgElement = SVG.linearGradient(
            id: "transformed",
            gradientTransform: [.rotate(angle: 45)]
        ) {
            SVG.stop(offset: .percentage(0), stopColor: .named("black"))
            SVG.stop(offset: .percentage(100), stopColor: .named("white"))
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("gradientTransform=\"rotate(45)\""))
    }
}
