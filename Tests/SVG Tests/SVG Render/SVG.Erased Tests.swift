import Byte
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

extension SVG.Erased {

    @Suite struct Test {
        @Suite struct Unit {

            @Test
            func `type erases text view`() {
                let string = render(SVG.Erased(SVG.Text("Hello")))
                #expect(string == "Hello")
            }

            @Test
            func `type erases element view`() {
                let circle = SVG.Element(tag: "circle") { SVG.Empty() }
                let styled = circle.fill(.named("blue")).stroke(.named("black"))
                let string = render(SVG.Erased(styled))
                #expect(string.contains("<circle"))
                #expect(string.contains("fill=\"blue\""))
            }

            @Test
            func `closure initializer works`() {
                let string = render(
                    SVG.Erased {
                        SVG.Text("From closure")
                    }
                )
                #expect(string == "From closure")
            }
        }
    }
}
