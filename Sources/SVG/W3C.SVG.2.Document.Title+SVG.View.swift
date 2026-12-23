public import W3C_SVG

extension W3C.SVG.`2`.Document.Title: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { SVG::SVG.Text(self.content) }
    }
}
