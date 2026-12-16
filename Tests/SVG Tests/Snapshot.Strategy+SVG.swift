import SVG
import SVG_Render
import Snapshot

extension Snapshot.Strategy where Input: SVG.View, Output == String {
    static var svg: Self {
        .svg()
    }

    static func svg(
        configuration: SVG.Context.Configuration = .pretty
    ) -> Self {
        Snapshot.Strategy<String, String>.lines.pullback { (value: Input) in
            String(value, configuration: configuration)
        }
    }
}
