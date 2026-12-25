import ASCII
public import Byte
import Dictionary_Ordered
import Renderer
import Renderer_Document

extension SVG {
    @frozen public struct Element<Content: SVG.View>: SVG.View {
        let tag: String

        @Renderer.Document.Builder public let content: Content?

        public init(tag: String, @Renderer.Document.Builder content: () -> Content? = { Never?.none }) {
            self.tag = tag
            self.content = content()
        }
    }
}

extension SVG.Element {
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        context.startLine(in: &buffer)

        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.lessThanSign))
        buffer.append(contentsOf: svg.tag.utf8.lazy.map(Byte.init(bitPattern:)))

        for entry in context.attributes {
            let name = entry.key
            let value = entry.value
            buffer.append(Byte(bitPattern: ASCII.SPACE.sp))
            buffer.append(contentsOf: name.utf8.lazy.map(Byte.init(bitPattern:)))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.equalsSign))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.quotationMark))

            for byte in value.utf8.lazy.map(Byte.init(bitPattern:)) {
                switch byte {
                case Byte(bitPattern: ASCII.Character.Graphic.quotationMark):
                    buffer.append(contentsOf: SVG.Escape.quotation)

                case Byte(bitPattern: ASCII.Character.Graphic.apostrophe):
                    buffer.append(contentsOf: SVG.Escape.apostrophe)

                case Byte(bitPattern: ASCII.Character.Graphic.ampersand):
                    buffer.append(contentsOf: SVG.Escape.ampersand)

                case Byte(bitPattern: ASCII.Character.Graphic.lessThanSign):
                    buffer.append(contentsOf: SVG.Escape.less)

                case Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign):
                    buffer.append(contentsOf: SVG.Escape.greater)

                default:
                    buffer.append(byte)
                }
            }

            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.quotationMark))
        }
        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign))
        let opened = buffer.count
        let outer = context.layout
        context.layout = .init(isInline: outer.isInline || svg.tag == "text")

        if let content = svg.content {
            let oldAttributes = context.attributes
            let oldIndentation = context.indentation
            defer {
                context.attributes = oldAttributes
                context.indentation = oldIndentation
            }
            context.attributes.removeAll()
            context.indentation += context.configuration.indentation
            Content._render(content, into: &buffer, context: &context)
        }

        let hasLines = context.layout.hasLines
        if buffer.count == opened {
            buffer.remove(at: buffer.index(buffer.startIndex, offsetBy: opened - 1))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.slant))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign))
        } else {
            if hasLines { context.startLine(in: &buffer) }
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.lessThanSign))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.slant))
            buffer.append(contentsOf: svg.tag.utf8.lazy.map(Byte.init(bitPattern:)))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign))
        }

        context.layout = outer
        context.layout.hasLines = outer.hasLines || hasLines
        context.layout.followsBlock = !outer.isInline
    }
}

extension SVG.Element: Sendable where Content: Sendable {}
