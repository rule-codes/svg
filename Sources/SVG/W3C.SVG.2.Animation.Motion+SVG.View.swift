import Dictionary_Ordered
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Animation.Motion {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("path", self.path.map(W3C.SVG.`2`.Paths.Path.Serializer.serialize))
            .field("keyPoints", self.keyPoints?.description)
            .field("rotate", self.rotate?.description)
            .href(self.href?.value)
            .timing(self.timing)
            .values(self.values)
    }
}

extension W3C.SVG.`2`.Animation.Motion: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
