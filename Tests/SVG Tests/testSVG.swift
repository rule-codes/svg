import SVG
import W3C_SVG

func testSVG<C: SVG.View>(
    width: W3C.SVG.Types.Length? = nil,
    height: W3C.SVG.Types.Length? = nil,
    viewBox: W3C.SVG.Types.View.Box? = nil,
    @SVG.Builder content: () -> C
) -> some SVG.View {
    W3C.SVG.Document.SVG(
        width: width,
        height: height,
        viewBox: viewBox
    )(content)
}
