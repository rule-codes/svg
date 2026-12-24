import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.Document.Metadata {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
    }
}

extension W3C.SVG.Document.Metadata: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
