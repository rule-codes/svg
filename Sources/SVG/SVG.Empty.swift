public import Byte

extension SVG {
    @frozen public struct Empty: SVG.View, Hashable {

        public init() {}
    }
}

extension SVG.Empty {

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {

    }

    public typealias Content = Never
}
