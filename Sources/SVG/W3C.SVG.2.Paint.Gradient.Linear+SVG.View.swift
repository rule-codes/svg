import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Gradient.Linear {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(\.spelling))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(\.spelling))
    }
}

extension W3C.SVG.`2`.Paint.Gradient.Linear: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
