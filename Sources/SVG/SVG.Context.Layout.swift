import Byte

extension SVG.Context {
    struct Layout: Sendable {
        var isInline = false
        var hasLines = false
        var followsBlock = false
    }
}

extension SVG.Context {
    mutating func startLine<Buffer: RangeReplaceableCollection>(
        in buffer: inout Buffer
    ) where Buffer.Element == Byte {
        guard !configuration.newline.isEmpty, !layout.isInline else { return }
        if !buffer.isEmpty { buffer.append(contentsOf: configuration.newline) }
        buffer.append(contentsOf: indentation)
        layout.hasLines = true
        layout.followsBlock = false
    }

    mutating func leaveBlock<Buffer: RangeReplaceableCollection>(
        in buffer: inout Buffer
    ) where Buffer.Element == Byte {
        if layout.followsBlock { startLine(in: &buffer) }
    }
}
