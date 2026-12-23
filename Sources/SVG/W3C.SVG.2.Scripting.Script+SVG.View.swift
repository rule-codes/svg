import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Scripting.Script: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) {
            if let content = self.content {
                SVG::SVG.Text(content)
            }
        }
        .href(self.href?.value)
        .type(self.type)
        .field("crossorigin", self.crossorigin)
    }
}
