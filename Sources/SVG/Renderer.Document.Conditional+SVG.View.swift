public import Byte
public import Renderer
public import Renderer_Document

extension Renderer.Document.Conditional: SVG.View where First: SVG.View, Second: SVG.View {
    public typealias Content = Never
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        switch svg {
        case .first(let first): First._render(first, into: &buffer, context: &context)
        case .second(let second): Second._render(second, into: &buffer, context: &context)
        }
    }
}
