import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Linking.Anchor {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .href(self.href?.value)
            .target(self.target)
            .download(self.download)
            .field("ping", self.ping)
            .rel(self.rel)
            .hreflang(self.hreflang)
            .type(self.type)
            .field("referrerpolicy", self.referrerpolicy)
    }
}

extension W3C.SVG.`2`.Linking.Anchor: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
