import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Pattern {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits.map(\.spelling))
            .field("patternContentUnits", self.patternContentUnits.map(\.spelling))
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Paint.Pattern: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
