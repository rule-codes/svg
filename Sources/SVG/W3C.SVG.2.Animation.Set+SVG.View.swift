import Dictionary_Ordered
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Animation.Set {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .field("to", self.to)
            .href(self.href?.value)
            .timing(self.timing)
    }
}

extension W3C.SVG.`2`.Animation.Set: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
