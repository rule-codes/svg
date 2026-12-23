import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.ConvolveMatrix {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("order", self.order?.description)
            .field("kernelMatrix", self.kernelMatrix?.description)
            .attribute("divisor", self.divisor)
            .attribute("bias", self.bias)
            .field("targetX", self.targetX.map(\.description))
            .field("targetY", self.targetY.map(\.description))
            .field("edgeMode", self.edgeMode.map(\.spelling))
            .field("preserveAlpha", self.preserveAlpha.map { $0 ? "true" : "false" })
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.ConvolveMatrix: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
