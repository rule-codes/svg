import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension Geometry.Orthotope: SVG.View where Scalar == Double, Space == W3C.SVG.Space, N == 2 {
    public var body: some SVG.View {
        svg
    }
}
