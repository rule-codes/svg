import SVG
import SVG_Render
import Test

extension Test::Test.Snapshot.Strategy where Value: SVG.View, Format == String {
    static var svg: Self {
        .svg()
    }

    static func svg(
        configuration: SVG.Context.Configuration = .pretty
    ) -> Self {
        Test::Test.Snapshot.Strategy<String, String>.lines.pullback { value in
            String(value, configuration: configuration)
        }
    }
}
