import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.SpecularLighting {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("surfaceScale", self.surfaceScale)
            .attribute("specularConstant", self.specularConstant)
            .attribute("specularExponent", self.specularExponent)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.SpecularLighting: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
