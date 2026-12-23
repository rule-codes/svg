import Byte
import Renderer
import Renderer_Document
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite
struct `Shapes Tests` {

    static var circle: W3C.SVG.`2`.SVGGeometry.Circle {
        get throws { try W3C.SVG.`2`.SVGGeometry.Circle(cx: 1, cy: 2, r: W3C.SVG.`2`.SVGGeometry.Radius(3)) }
    }

    static var ellipse: W3C.SVG.`2`.SVGGeometry.Ellipse {
        get throws { try W3C.SVG.`2`.SVGGeometry.Ellipse(cx: 1, cy: 2, rx: W3C.SVG.`2`.SVGGeometry.Width(4), ry: W3C.SVG.`2`.SVGGeometry.Height(3)) }
    }

    static let triangle = W3C.SVG.`2`.SVGGeometry.Polygon((0, 0), (4, 0), (0, 3))

    @Test
    func `a shape is drawn as the element of its geometry`() throws {
        #expect(try render(Self.circle) == #"<circle r="3" cy="2" cx="1"></circle>"#)
        #expect(try render(Self.ellipse) == #"<ellipse ry="3" rx="4" cy="2" cx="1"></ellipse>"#)
        #expect(render(Self.triangle) == #"<polygon points="0,0 4,0 0,3"></polygon>"#)
        #expect(render(W3C.SVG.`2`.SVGGeometry.Rectangle(x: 1, y: 2, width: 3, height: 4)) == #"<rect height="4" width="3" y="2" x="1"></rect>"#)
        #expect(render(W3C.SVG.`2`.Shapes.Line(x1: 1, y1: 2, x2: 3, y2: 4)) == #"<line y2="4" x2="3" y1="2" x1="1"></line>"#)
    }

    @Test
    func `a path's geometry is drawn as path data`() throws {
        let path = try W3C.SVG.`2`.Paths.Path.Parser.parse("M 0 0 L 4 3")
        #expect(render(path.svg) == #"<path d="M0,0 L4,3"></path>"#)
    }

    @Test
    func `a shape holds the animation written inside it`() throws {
        let grown = try Self.circle { W3C.SVG.`2`.Animation.Set(attributeName: "r", to: "5") }
        #expect(render(grown) == #"<circle r="3" cy="2" cx="1"><set to="5" attributeName="r"></set></circle>"#)
    }

    @Test
    func `a shape takes the attributes that no element has as a field`() throws {
        let drawn = try Self.circle.id("dot").style("opacity: 0.5").pathLength(1).transform([.translate(x: 1, y: 2)])
        #expect(render(drawn) == #"<circle transform="translate(1 2)" pathLength="1" style="opacity: 0.5" id="dot" r="3" cy="2" cx="1"></circle>"#)
    }
}

private struct Badge: SVG.View, CustomStringConvertible {
    var body: some SVG.View { SVG.Text("new") }
}

@Suite
struct `Composition Tests` {

    @Test
    func `a printable view describes itself as its drawing`() {
        #expect("\(Badge())" == "new")
    }

    @Test(.timeLimit(.minutes(1)))
    func `a view that draws itself has no body to read`() async {
        await #expect(processExitsWith: .failure) { _ = SVG.Text("a").body }
    }

    static func either(_ first: Bool) -> some SVG.View {
        SVG.Group {
            if first { "a" } else { SVG.Raw("<b/>") }
        }
    }

    @Test
    func `a view with two forms draws the one that was chosen`() {
        #expect(render(Self.either(true)) == "a")
        #expect(render(Self.either(false)) == "<b/>")
    }

    @Test
    func `a pair draws both views, and neither passes its attributes to the other`() {
        let dot = SVG.Element<Never>(tag: "circle")
        #expect(render(Renderer.Document.Pair(first: dot.id("a"), second: dot)) == #"<circle id="a"></circle><circle></circle>"#)
    }

    @Test
    func `attributes given by name are written in the order given, and one without a value is left out`() {
        let drawn = SVG.Element<Never>(tag: "g").attribute("a", "1").attribute("b", "2").attribute("c", nil)
        #expect(render(drawn) == #"<g a="1" b="2"></g>"#)
    }

    static let nested = SVG.Element(tag: "g") { SVG.Element<Never>(tag: "circle") }

    @Test
    func `a view is drawn as a string in the layout asked`() {
        #expect(String(Self.nested) == "<g><circle></circle></g>")
        #expect(String(Self.nested, configuration: .pretty) == "<g>\n  <circle>\n  </circle>\n</g>")
    }

    @Test(.timeLimit(.minutes(1)))
    func `an async caller gets the same string`() async {
        #expect(await String(Self.nested) == "<g><circle></circle></g>")
        #expect(await String(Self.nested, configuration: .pretty) == "<g>\n  <circle>\n  </circle>\n</g>")
    }

    @Test
    func `attributes keep the order they were first set in, and the last value of each`() {
        var attributes = SVG.Context.Attributes()
        #expect(attributes.count == 0)
        attributes.set("a", "1")
        attributes.set("b", "2")
        attributes.set("a", "3")
        attributes.set("b", "4")
        #expect(attributes.count == 2)
        #expect(attributes["a"] == "3" && attributes["b"] == "4" && attributes["c"] == nil)
        #expect(Array(attributes).map(\.key) == ["a", "b"])
    }
}
