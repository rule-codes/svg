public import SVG
import W3C_SVG

public func testSVG<C: SVG.View>(
    width: W3C.SVG.`2`.Types.Length? = nil,
    height: W3C.SVG.`2`.Types.Length? = nil,
    viewBox: W3C.SVG.`2`.Types.View.Box? = nil,
    @SVG.Builder content: () -> C
) -> some SVG.View {
    W3C.SVG.`2`.Document.SVG(
        width: width,
        height: height,
        viewBox: viewBox
    )(content)
}
