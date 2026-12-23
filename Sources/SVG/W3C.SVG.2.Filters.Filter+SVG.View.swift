import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Filter {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .field("filterUnits", self.filterUnits.map(\.spelling))
            .field("primitiveUnits", self.primitiveUnits.map(\.spelling))
    }
}

extension W3C.SVG.`2`.Filters.Filter: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
