import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.Linking.View: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        SVG::SVG.Element(tag: Self.tagName) { SVG::SVG.Empty() }
            .field("id", self.id)
            .viewBox(self.viewBox)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
