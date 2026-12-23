public import Byte
import Renderer
import Renderer_Document

extension SVG {
    @frozen public struct Erased: SVG.View {
        let renderInto: (inout [Byte], inout SVG.Context) -> Void

        public init<T: SVG.View>(_ base: T) {
            self.renderInto = { bytes, context in T._render(base, into: &bytes, context: &context) }
        }
    }
}

extension SVG.Erased {
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: SVG.Erased,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        var bytes: [Byte] = []
        svg.renderInto(&bytes, &context)
        buffer.append(contentsOf: bytes)
    }

    public typealias Content = Never
}

extension SVG.Erased {
    public init<Content: SVG.View>(@Renderer.Document.Builder _ closure: () -> Content) {
        self.init(closure())
    }
}
