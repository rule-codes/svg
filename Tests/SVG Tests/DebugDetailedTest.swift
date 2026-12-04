import Space_Test_Support
import SVG
import Testing

@Suite
struct `Debug Detailed` {

    @Test
    func `Detailed attribute flow`() {

        let circleElement = SVG.circle(cx: 50, cy: 50, r: 40)
            .fill(.named("blue"))
            .stroke(.named("black"))

        let circleRendered = String(circleElement)
        #expect(circleRendered.contains("<circle"))
        #expect(circleRendered.contains("fill=\"blue\""))
        #expect(circleRendered.contains("stroke=\"black\""))
        #expect(circleRendered.contains("cx=\"50"))
        #expect(circleRendered.contains("cy=\"50"))
        #expect(circleRendered.contains("r=\"40"))

        let chainedCircle = SVG.circle(cx: 50, cy: 50, r: 40)
            .fill(.named("green"))
            .stroke(.named("red"))
            .strokeWidth(2)
        let chainedResult = String(chainedCircle)
        #expect(chainedResult.contains("fill=\"green\""))
        #expect(chainedResult.contains("stroke=\"red\""))
        #expect(chainedResult.contains("stroke-width=\"2"))
    }
}
