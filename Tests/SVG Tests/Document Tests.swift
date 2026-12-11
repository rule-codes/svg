import SVG
import Space
import Testing

@Suite
struct `Document Tests` {

    @Test
    func `SVG element renders with dimensions`() throws {
        let circle = try SVG.circle(cx: 50, cy: 50, r: 40)
        let svgElement = svg(width: 100, height: 100) {
            circle
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("<svg"))
        #expect(rendered.contains("width=\"100\""))
        #expect(rendered.contains("height=\"100\""))
        #expect(rendered.contains("<circle"))
        #expect(rendered.contains("</svg>"))
    }

    @Test
    func `SVG with nested elements renders correctly`() {
        let svgElement = svg(width: 100, height: 100) {
            SVG.rect(x: 10, y: 10, width: 80, height: 80)
        }

        let rendered = String(svgElement)
        #expect(rendered.contains("<svg"))
        #expect(rendered.contains("<rect"))
        #expect(rendered.contains("</svg>"))
    }

    @Test
    func `Pretty printing works correctly`() throws {
        let circle = try SVG.circle(cx: 50, cy: 50, r: 40)
        let svgElement = svg {
            SVG.g {
                circle
                SVG.rect(x: 10, y: 10, width: 30, height: 30)
            }
        }

        let rendered = String(svgElement, configuration: .pretty)
        #expect(rendered.contains("\n"))
        #expect(rendered.contains("  "))
    }

    @Test
    func `Compact rendering works correctly`() throws {
        let circle = try SVG.circle(cx: 50, cy: 50, r: 40)
        let svgElement = svg {
            circle
        }

        let rendered = String(svgElement)
        #expect(!rendered.contains("\n"))
    }

    @Test
    func `SVG document declares the SVG namespace on its outermost element`() throws {
        let circle = try SVG.circle(cx: 50, cy: 50, r: 40)
        let document = SVG.Document(svg(width: 100, height: 100)) {
            SVG.g {
                circle
            }
        }

        let rendered = String(document)
        #expect(rendered.hasPrefix("<svg"))
        #expect(rendered.contains("xmlns=\"http://www.w3.org/2000/svg\""))
        #expect(rendered.contains("width=\"100\""))
        #expect(rendered.ranges(of: "xmlns=").count == 1)
        #expect(rendered.hasSuffix("</svg>"))
    }
}
