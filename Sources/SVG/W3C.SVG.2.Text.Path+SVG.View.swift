import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Text.Path {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG::SVG.Text(textContent)
            }
            content()
        }
        .href(self.href?.value)
        .field("startOffset", self.startOffset?.description)
        .field("method", self.method.map(\.spelling))
        .field("spacing", self.spacing.map(\.spelling))
        .field("side", self.side.map(\.spelling))
    }
}

extension W3C.SVG.`2`.Text.Path: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
