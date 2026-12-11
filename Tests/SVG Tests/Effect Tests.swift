import IETF_RFC_3987
import SVG
import Space
import Testing

@Suite
struct `Effect Tests` {

    @Test
    func `An accessible chart with a drop shadow, a pulse and a fitted label`() throws {
        let circle = try SVG.circle(cx: 50, cy: 50, r: 10)
        let drawing = SVG.Document(svg(viewBox: .init(minX: 0, minY: 0, width: 100, height: 100), preserveAspectRatio: .xMidYMidMeet)) {
            SVG.defs {
                SVG.filter(id: "shadow") {
                    SVG.feGaussianBlur(in: .sourceAlpha, stdDeviation: 2, result: "blur")
                    SVG.feOffset(in: "blur", dx: 1, dy: 1, result: "moved")
                    SVG.feMerge {
                        SVG.feMergeNode(in: "moved")
                        SVG.feMergeNode(in: .sourceGraphic)
                    }
                }
            }
            circle {
                SVG.animate(attributeName: "r", dur: .seconds(2), repeatCount: .indefinite, values: "10;12;10")
            }
            .filter(id: "shadow")
            .role(.graphicsSymbol)
            .ariaLabel("Live")
            SVG.text(x: 50, y: 90, textLength: 80, lengthAdjust: .spacing, content: "Status")
                .paintOrder(.init(.stroke))
                .class("label")
        }

        let rendered = String(drawing)
        #expect(rendered.contains(#"preserveAspectRatio="xMidYMid meet""#))
        #expect(rendered.contains("<filter "))
        #expect(rendered.contains(#"<feMergeNode in="SourceGraphic"></feMergeNode>"#))
        #expect(rendered.contains("<animate "))
        #expect(rendered.contains(#"repeatCount="indefinite""#))
        #expect(rendered.contains(#"role="graphics-symbol""#))
        #expect(rendered.contains(#"aria-label="Live""#))
        #expect(rendered.contains(#"textLength="80""#))
        #expect(rendered.contains(#"paint-order="stroke""#))
        #expect(rendered.contains(#"class="label""#))
    }

    @Test
    func `A shape moves along a path and a set changes it on click`() throws {
        let track = try IETF.RFC.`3987`.IRI.Reference("#track")
        let rendered = String(
            SVG.g {
                SVG.path(d: "M0,0 L100,0").id("track")
                SVG.rect(x: 0, y: 0, width: 4, height: 4) {
                    SVG.animateMotion(rotate: .auto, dur: .seconds(3)) {
                        SVG.mpath(href: track)
                    }
                    SVG.set(attributeName: "fill", to: "red", begin: "click")
                }
            }
        )
        #expect(rendered.contains(##"<mpath href="#track"></mpath>"##))
        #expect(rendered.contains(#"begin="click""#))
    }
}
