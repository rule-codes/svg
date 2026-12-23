public import Byte

extension Array: SVG.View where Element: SVG.View {
    public typealias Content = Never
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        for element in svg {
            Element._render(element, into: &buffer, context: &context)
        }
    }
}
