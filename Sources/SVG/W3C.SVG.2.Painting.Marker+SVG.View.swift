import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Painting.Marker {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .markerWidth(self.markerWidth)
            .markerHeight(self.markerHeight)
            .field("orient", self.orient)
            .field("markerUnits", self.markerUnits.map(\.spelling))
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Painting.Marker: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
