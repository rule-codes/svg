import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Function {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("type", self.type.map(\.spelling))
            .field("tableValues", self.tableValues?.description)
            .attribute("slope", self.slope)
            .attribute("intercept", self.intercept)
            .attribute("amplitude", self.amplitude)
            .attribute("exponent", self.exponent)
            .attribute("offset", self.offset)
    }
}

extension W3C.SVG.`2`.Filters.Function: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
