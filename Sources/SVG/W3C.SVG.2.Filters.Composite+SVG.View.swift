import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Composite {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .field("operator", self.operator.map(\.spelling))
            .attribute("k1", self.k1)
            .attribute("k2", self.k2)
            .attribute("k3", self.k3)
            .attribute("k4", self.k4)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Composite: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
