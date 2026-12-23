import Dictionary_Ordered
import Formatter
public import W3C_SVG

extension W3C.SVG.Context.Ellipse: SVG::SVG.View {
    public var body: some SVG::SVG.View {
        ellipse { SVG::SVG.Empty() }
    }
}
