import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Shapes.Line {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .x1(self.x1)
            .y1(self.y1)
            .x2(self.x2)
            .y2(self.y2)
    }
}

extension W3C.SVG.`2`.Shapes.Line: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        segment.svg
    }
}
