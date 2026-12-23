import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Turbulence {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("baseFrequency", self.baseFrequency?.description)
            .field("numOctaves", self.numOctaves.map(\.description))
            .attribute("seed", self.seed)
            .field("stitchTiles", self.stitchTiles.map(\.spelling))
            .field("type", self.type.map(\.spelling))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Turbulence: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
