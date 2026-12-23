import Byte
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite struct `Group Tests` {
    @Suite struct Unit {

        @Test
        func `composes children sequentially`() {
            let string = render(
                SVG.Group {
                    SVG.Text("Hello")
                    SVG.Text(" ")
                    SVG.Text("World")
                }
            )
            #expect(string == "Hello World")
        }

        @Test
        func `single child passes through`() {
            let string = render(
                SVG.Group {
                    SVG.Text("Only")
                }
            )
            #expect(string == "Only")
        }
    }

    @Suite struct `Edge Case` {

        @Test
        func `empty group renders nothing`() {
            let string = render(
                SVG.Group {
                    SVG.Empty()
                }
            )
            #expect(string.isEmpty)
        }
    }
}
