import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Styling.Style: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { SVG::SVG.Text(self.content) }
            .type(self.type)
            .field("media", self.media)
            .field("title", self.title)
    }
}
