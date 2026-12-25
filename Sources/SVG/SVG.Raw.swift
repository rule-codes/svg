public import Byte

extension SVG {
    @frozen public struct Raw: SVG.View, Hashable {

        let content: String

        public init(_ content: String) {
            self.content = content
        }
    }
}

extension SVG.Raw {

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        guard !svg.content.isEmpty else { return }
        context.leaveBlock(in: &buffer)
        buffer.append(contentsOf: svg.content.utf8.lazy.map(Byte.init(bitPattern:)))
    }

    public typealias Content = Never
}
