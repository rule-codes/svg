public import SVG_Render
public import W3C_SVG

extension SVG {
    @frozen public struct Document<Content: SVG.View>: SVG.View {
        public let root: W3C.SVG.`2`.Document.SVG

        let content: Content

        public init(
            _ root: W3C.SVG.`2`.Document.SVG,
            @SVG.Builder _ content: () -> Content = { SVG.Empty() }
        ) {
            self.root = root
            self.content = content()
        }
    }
}

extension SVG.Document {
    public static var namespace: String { "http://www.w3.org/2000/svg" }

    public var body: some SVG.View {
        root { content }
            .xmlns(Self.namespace)
    }
}
