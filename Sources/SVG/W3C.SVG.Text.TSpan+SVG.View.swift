import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.Text.TSpan {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) {
            Renderer.Document.Pair(first: self.content.map { SVG::SVG.Text($0) }, second: content())
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}

extension W3C.SVG.Text.TSpan: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
