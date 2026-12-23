import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Painting.Mask {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .field("maskUnits", self.maskUnits.map(\.spelling))
            .field("maskContentUnits", self.maskContentUnits.map(\.spelling))
    }
}

extension W3C.SVG.`2`.Painting.Mask: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
