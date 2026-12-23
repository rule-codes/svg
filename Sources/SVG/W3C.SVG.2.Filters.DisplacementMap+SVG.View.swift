import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.DisplacementMap {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .attribute("scale", self.scale)
            .field("xChannelSelector", self.xChannelSelector.map(\.spelling))
            .field("yChannelSelector", self.yChannelSelector.map(\.spelling))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DisplacementMap: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
