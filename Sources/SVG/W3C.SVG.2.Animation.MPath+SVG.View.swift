import Dictionary_Ordered
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Animation.MPath: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { SVG::SVG.Empty() }
            .href(self.href?.value)
    }
}
