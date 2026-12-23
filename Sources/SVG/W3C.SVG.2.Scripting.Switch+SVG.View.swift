import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Scripting.Switch {

    public func callAsFunction<Content: SVG::SVG.View>(
        @Renderer.Document.Builder _ content: () -> Content
    ) -> some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { content() }
    }
}

extension W3C.SVG.`2`.Scripting.Switch: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        self { SVG::SVG.Empty() }
    }
}
