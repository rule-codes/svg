import SVG
import Space
import Testing

@Suite
struct `Debug Tests` {
    @Test
    func `Simple circle renders`() throws {
        let svgElement = try SVG.circle(cx: 50, cy: 50, r: 40)

        let rendered = String(svgElement)
        #expect(!rendered.isEmpty)
        #expect(rendered.contains("<circle"))
    }

    @Test
    func `Circle with attributes renders`() throws {
        let circleElement = try SVG.circle(cx: 50, cy: 50, r: 40)
            .fill(.named("red"))
            .stroke(.named("black"))
            .strokeWidth(2)

        let rendered = String(circleElement)
        #expect(!rendered.isEmpty)
        #expect(rendered.contains("<circle"))
        #expect(rendered.contains("fill=\"red\""))
        #expect(rendered.contains("stroke=\"black\""))
    }

    @Test
    func `Check SVG rendering for consistency`() throws {
        let circle = try SVG.circle(cx: 50, cy: 50, r: 40)
        let svgElement = svg(width: 100, height: 100) {
            circle
                .fill(.named("red"))
                .stroke(.named("black"))
                .strokeWidth(2)
        }

        let output = String(svgElement, configuration: .pretty)

        #expect(output.contains("<svg"))
        #expect(output.contains("width=\"100\""))
        #expect(output.contains("height=\"100\""))
        #expect(output.contains("<circle"))
        #expect(output.contains("fill=\"red\""))
        #expect(output.contains("stroke=\"black\""))
        #expect(output.contains("stroke-width=\"2\""))
        #expect(output.contains("</svg>"))
    }

    @Test
    func `Attributes render`() throws {
        let svgElement = try SVG.circle(cx: 50, cy: 50, r: 40)
            .fill(.named("red"))
            .stroke(.named("black"))
            .strokeWidth(3)

        let rendered = String(svgElement)
        #expect(rendered.contains("fill"))
        #expect(rendered.contains("stroke"))
    }

    @Test
    func `Detailed attribute flow`() throws {

        let circleElement = try SVG.circle(cx: 50, cy: 50, r: 40)
            .fill(.named("blue"))
            .stroke(.named("black"))

        let circleRendered = String(circleElement)
        #expect(circleRendered.contains("<circle"))
        #expect(circleRendered.contains("fill=\"blue\""))
        #expect(circleRendered.contains("stroke=\"black\""))
        #expect(circleRendered.contains("cx=\"50"))
        #expect(circleRendered.contains("cy=\"50"))
        #expect(circleRendered.contains("r=\"40"))

        let chainedCircle = try SVG.circle(cx: 50, cy: 50, r: 40)
            .fill(.named("green"))
            .stroke(.named("red"))
            .strokeWidth(2)
        let chainedResult = String(chainedCircle)
        #expect(chainedResult.contains("fill=\"green\""))
        #expect(chainedResult.contains("stroke=\"red\""))
        #expect(chainedResult.contains("stroke-width=\"2"))
    }
}
