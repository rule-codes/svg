import Renderer
import Renderer_Document

extension SVG {
    @frozen public struct Group<Content: SVG.View>: SVG.View {
        let content: Content

        public init(@Renderer.Document.Builder _ content: () -> Content) {
            self.content = content()
        }
    }
}

extension SVG.Group {
    public var body: some SVG.View {
        content
    }
}
