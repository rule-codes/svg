import Byte
import SVG
import Testing

private func render(_ view: some SVG.View, _ configuration: SVG.Context.Configuration = .default) -> String {
    String(decoding: [Byte](view, configuration: configuration), as: UTF8.self)
}

@Suite struct `SVG.Element Layout Tests` {
    @Test
    func `an element without content closes itself`() {
        #expect(render(SVG.Element<Never>(tag: "path")) == "<path/>")
        #expect(render(SVG.Element<Never>(tag: "path").fill(.named("red"))) == #"<path fill="red"/>"#)
        #expect(render(SVG.Element(tag: "g") { SVG.Text("") }) == "<g/>")
        #expect(render(SVG.Element(tag: "g") { SVG.Raw("") }) == "<g/>")
    }

    @Test
    func `an indented empty shape stays on one line`() {
        let view = SVG.Element(tag: "svg") {
            SVG.Element<Never>(tag: "path")
            SVG.Element<Never>(tag: "rect")
        }
        #expect(
            render(view, .pretty) == """
                <svg>
                  <path/>
                  <rect/>
                </svg>
                """
        )
    }

    @Test
    func `text stays beside its tag and text after a block starts a line`() {
        let view = SVG.Element(tag: "g") {
            SVG.Element(tag: "title") { SVG.Text("a") }
            SVG.Text("b")
        }
        #expect(
            render(view, .pretty) == """
                <g>
                  <title>a</title>
                  b
                </g>
                """
        )
    }

    @Test
    func `nothing is added inside text`() {
        let view = SVG.Element(tag: "text") {
            SVG.Text("a")
            SVG.Element(tag: "tspan") { SVG.Text("b") }
            SVG.Text("c")
        }
        #expect(render(view, .pretty) == "<text>a<tspan>b</tspan>c</text>")
    }
}
