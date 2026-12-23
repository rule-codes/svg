public import Byte
import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
import Space
public import W3C_SVG

extension SVG {
    public protocol View {
        associatedtype Content: SVG.View
        @Renderer.Document.Builder var body: Content { get }

        static func _render<Buffer: RangeReplaceableCollection>(
            _ svg: Self,
            into buffer: inout Buffer,
            context: inout SVG.Context
        ) where Buffer.Element == Byte
    }
}

extension SVG.View where Content == Never {

    public var body: Never {
        fatalError("Content is Never and must not be accessed.")
    }
}

extension SVG.View where Content: SVG.View {
    @inlinable
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        Content._render(svg.body, into: &buffer, context: &context)
    }
}

extension SVG.View {
    public func attribute(_ name: String, _ value: String? = "") -> SVG._Attributes<Self> {
        var attrs = SVG.Context.Attributes()
        if let value {
            attrs.set(name, value)
        }
        return SVG._Attributes(content: self, attributes: attrs)
    }

    public func attribute(_ name: String, _ value: Double?) -> SVG._Attributes<Self> {
        attribute(name, value?.formatted(Formatter.Number()))
    }

    public func attribute<Tag>(
        _ name: String,
        _ value: Tagged<Tag, Double>?
    ) -> SVG._Attributes<Self> {
        attribute(name, value?.formatted(Formatter.Number()))
    }
}

extension CustomStringConvertible where Self: SVG.View {
    public var description: String {
        String(self)
    }
}

extension SVG.View {

    public func id(_ value: String) -> SVG._Attributes<Self> {
        attribute("id", value)
    }

    public func style(_ value: String) -> SVG._Attributes<Self> {
        attribute("style", value)
    }
}

extension SVG.View {

    public func x(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG._Attributes<Self> {
        attribute("x", value)
    }

    public func y(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG._Attributes<Self> {
        attribute("y", value)
    }

    public func width(_ value: W3C.SVG.`2`.SVGGeometry.Width?) -> SVG._Attributes<Self> {
        attribute("width", value)
    }

    public func height(_ value: W3C.SVG.`2`.SVGGeometry.Height?) -> SVG._Attributes<Self> {
        attribute("height", value)
    }

    public func cx(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG._Attributes<Self> {
        attribute("cx", value)
    }

    public func cy(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG._Attributes<Self> {
        attribute("cy", value)
    }

    public func r(_ value: W3C.SVG.`2`.SVGGeometry.Radius?) -> SVG._Attributes<Self> {
        attribute("r", value)
    }

    public func rx(_ value: W3C.SVG.`2`.SVGGeometry.Width?) -> SVG._Attributes<Self> {
        attribute("rx", value)
    }

    public func ry(_ value: W3C.SVG.`2`.SVGGeometry.Height?) -> SVG._Attributes<Self> {
        attribute("ry", value)
    }

    public func x1(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG._Attributes<Self> {
        attribute("x1", value)
    }

    public func y1(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG._Attributes<Self> {
        attribute("y1", value)
    }

    public func x2(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG._Attributes<Self> {
        attribute("x2", value)
    }

    public func y2(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG._Attributes<Self> {
        attribute("y2", value)
    }

    public func dx(_ value: W3C.SVG.`2`.SVGGeometry.Dx?) -> SVG._Attributes<Self> {
        attribute("dx", value)
    }

    public func dy(_ value: W3C.SVG.`2`.SVGGeometry.Dy?) -> SVG._Attributes<Self> {
        attribute("dy", value)
    }

    public func points(_ value: String?) -> SVG._Attributes<Self> {
        attribute("points", value)
    }

    public func d(_ value: String?) -> SVG._Attributes<Self> {
        attribute("d", value)
    }

    public func pathLength(_ value: Double?) -> SVG._Attributes<Self> {
        attribute("pathLength", value)
    }
}

extension SVG.View {

    public func viewBox(_ value: W3C.SVG.`2`.Types.View.Box?) -> SVG._Attributes<Self> {
        attribute("viewBox", value?.description)
    }

    public func preserveAspectRatio(_ value: W3C.SVG.`2`.Types.Fit?) -> SVG._Attributes<Self> {
        attribute("preserveAspectRatio", value?.description)
    }

    public func xmlns(_ value: String) -> SVG._Attributes<Self> {
        attribute("xmlns", value)
    }
}

extension SVG.View {

    public func href(_ value: String?) -> SVG._Attributes<Self> {
        attribute("href", value)
    }

    public func xlinkHref(_ value: String?) -> SVG._Attributes<Self> {
        attribute("xlink:href", value)
    }

    public func target(_ value: String?) -> SVG._Attributes<Self> {
        attribute("target", value)
    }

    public func download(_ value: String?) -> SVG._Attributes<Self> {
        attribute("download", value)
    }

    public func rel(_ value: String?) -> SVG._Attributes<Self> {
        attribute("rel", value)
    }

    public func hreflang(_ value: String?) -> SVG._Attributes<Self> {
        attribute("hreflang", value)
    }

    public func type(_ value: String?) -> SVG._Attributes<Self> {
        attribute("type", value)
    }
}

extension SVG.View {

    public func refX(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG._Attributes<Self> {
        attribute("refX", value)
    }

    public func refY(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG._Attributes<Self> {
        attribute("refY", value)
    }

    public func markerWidth(_ value: W3C.SVG.`2`.SVGGeometry.Width?) -> SVG._Attributes<Self> {
        attribute("markerWidth", value)
    }

    public func markerHeight(_ value: W3C.SVG.`2`.SVGGeometry.Height?) -> SVG._Attributes<Self> {
        attribute("markerHeight", value)
    }
}

extension SVG.View {

    public func textLength(_ value: W3C.SVG.`2`.Types.Length?) -> SVG._Attributes<Self> {
        attribute("textLength", value?.description)
    }

    public func lengthAdjust(_ value: W3C.SVG.`2`.Text.Text.LengthAdjust?) -> SVG._Attributes<Self> {
        attribute("lengthAdjust", value.map(\.spelling))
    }
}

extension SVG.View {
    func field(_ name: String, _ value: String?) -> SVG._Attributes<Self> {
        attribute(name, value)
    }
}

extension SVG.View {

    func timing(_ timing: W3C.SVG.`2`.Animation.Timing) -> SVG._Attributes<Self> {
        var attributes = SVG.Context.Attributes()
        func set(_ name: String, _ value: String?) {
            if let value { attributes.set(name, value) }
        }
        set("begin", timing.begin)
        set("dur", timing.dur?.description)
        set("end", timing.end)
        set("min", timing.min?.description)
        set("max", timing.max?.description)
        set("restart", timing.restart.map(\.spelling))
        set("repeatCount", timing.repeatCount?.description)
        set("repeatDur", timing.repeatDur?.description)
        set("fill", timing.fill.map(\.spelling))
        return SVG._Attributes(content: self, attributes: attributes)
    }

    func values(_ values: W3C.SVG.`2`.Animation.Values) -> SVG._Attributes<Self> {
        var attributes = SVG.Context.Attributes()
        func set(_ name: String, _ value: String?) {
            if let value { attributes.set(name, value) }
        }
        set("calcMode", values.calcMode.map(\.spelling))
        set("values", values.values)
        set("keyTimes", values.keyTimes?.description)
        set("keySplines", values.keySplines?.description)
        set("from", values.from)
        set("to", values.to)
        set("by", values.by)
        set("additive", values.additive.map(\.spelling))
        set("accumulate", values.accumulate.map(\.spelling))
        return SVG._Attributes(content: self, attributes: attributes)
    }
}

extension SVG.View {

    public func role(_ role: W3C.SVG.`2`.Accessibility.Role) -> SVG._Attributes<Self> {
        attribute("role", role.spelling)
    }

    public func ariaLabel(_ label: String) -> SVG._Attributes<Self> {
        attribute("aria-label", label)
    }

    public func ariaLabelledby(_ ids: String...) -> SVG._Attributes<Self> {
        attribute("aria-labelledby", ids.joined(separator: " "))
    }

    public func ariaDescribedby(_ ids: String...) -> SVG._Attributes<Self> {
        attribute("aria-describedby", ids.joined(separator: " "))
    }

    public func ariaDescription(_ description: String) -> SVG._Attributes<Self> {
        attribute("aria-description", description)
    }

    public func ariaRoledescription(_ description: String) -> SVG._Attributes<Self> {
        attribute("aria-roledescription", description)
    }

    public func ariaHidden() -> SVG._Attributes<Self> {
        attribute("aria-hidden", "true")
    }

    public func aria(_ property: String, _ value: String) -> SVG._Attributes<Self> {
        attribute("aria-" + property, value)
    }

    public func lang(_ tag: String) -> SVG._Attributes<Self> {
        attribute("lang", tag)
    }

    public func tabindex(_ focus: SVG.Focus) -> SVG._Attributes<Self> {
        attribute("tabindex", focus.index)
    }
}

extension SVG.View {

    public func fill(_ paint: W3C.SVG.`2`.Painting.Paint) -> SVG._Attributes<Self> {
        attribute("fill", paint.description)
    }

    public func fillOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("fill-opacity", opacity.description)
    }

    public func fillRule(_ rule: W3C.SVG.`2`.Painting.FillRule) -> SVG._Attributes<Self> {
        attribute("fill-rule", rule.spelling)
    }

    public func stroke(_ paint: W3C.SVG.`2`.Painting.Paint) -> SVG._Attributes<Self> {
        attribute("stroke", paint.description)
    }

    public func strokeWidth(_ width: W3C.SVG.`2`.Types.Length) -> SVG._Attributes<Self> {
        attribute("stroke-width", width.description)
    }

    public func strokeOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("stroke-opacity", opacity.description)
    }

    public func strokeLinecap(_ cap: W3C.SVG.`2`.Painting.Line.Cap) -> SVG._Attributes<Self> {
        attribute("stroke-linecap", cap.spelling)
    }

    public func strokeLinejoin(_ join: W3C.SVG.`2`.Painting.Line.Join) -> SVG._Attributes<Self> {
        attribute("stroke-linejoin", join.spelling)
    }

    public func strokeDasharray(_ dashes: W3C.SVG.`2`.Painting.Line.Dashes) -> SVG._Attributes<Self> {
        attribute("stroke-dasharray", dashes.description)
    }

    public func strokeDashoffset(_ offset: W3C.SVG.`2`.Types.Length) -> SVG._Attributes<Self> {
        attribute("stroke-dashoffset", offset.description)
    }

    public func strokeMiterlimit(_ limit: Double) -> SVG._Attributes<Self> {
        attribute("stroke-miterlimit", limit)
    }

    public func vectorEffect(_ effect: W3C.SVG.`2`.Painting.VectorEffect) -> SVG._Attributes<Self> {
        attribute("vector-effect", effect.spelling)
    }

    public func paintOrder(_ order: W3C.SVG.`2`.Painting.Order) -> SVG._Attributes<Self> {
        attribute("paint-order", order.description)
    }

    public func shapeRendering(_ rendering: W3C.SVG.`2`.Painting.ShapeRendering) -> SVG._Attributes<Self> {
        attribute("shape-rendering", rendering.spelling)
    }

    public func textRendering(_ rendering: W3C.SVG.`2`.Painting.TextRendering) -> SVG._Attributes<Self> {
        attribute("text-rendering", rendering.spelling)
    }

    public func imageRendering(_ rendering: W3C.SVG.`2`.Painting.ImageRendering) -> SVG._Attributes<Self> {
        attribute("image-rendering", rendering.spelling)
    }

    public func color(_ color: W3C.SVG.`2`.Types.Color) -> SVG._Attributes<Self> {
        attribute("color", color.description)
    }

    public func opacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("opacity", opacity.description)
    }

    public func stopColor(_ color: W3C.SVG.`2`.Types.Color) -> SVG._Attributes<Self> {
        attribute("stop-color", color.description)
    }

    public func stopOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("stop-opacity", opacity.description)
    }

    public func transform(_ list: W3C.SVG.`2`.Types.Transform.List) -> SVG._Attributes<Self> {
        attribute("transform", list.description)
    }
}

extension SVG.View {

    public func clipRule(_ rule: W3C.SVG.`2`.Painting.FillRule) -> SVG._Attributes<Self> {
        attribute("clip-rule", rule.spelling)
    }

    public func clipPath(id: String) -> SVG._Attributes<Self> {
        attribute("clip-path", "url(#\(id))")
    }

    public func mask(id: String) -> SVG._Attributes<Self> {
        attribute("mask", "url(#\(id))")
    }

    public func filter(id: String) -> SVG._Attributes<Self> {
        attribute("filter", "url(#\(id))")
    }

    public func markerStart(id: String) -> SVG._Attributes<Self> {
        attribute("marker-start", "url(#\(id))")
    }

    public func markerMid(id: String) -> SVG._Attributes<Self> {
        attribute("marker-mid", "url(#\(id))")
    }

    public func markerEnd(id: String) -> SVG._Attributes<Self> {
        attribute("marker-end", "url(#\(id))")
    }
}

extension SVG.View {

    public func display(_ display: W3C.SVG.`2`.Rendering.Display) -> SVG._Attributes<Self> {
        attribute("display", display.spelling)
    }

    public func visibility(_ visibility: W3C.SVG.`2`.Rendering.Visibility) -> SVG._Attributes<Self> {
        attribute("visibility", visibility.spelling)
    }

    public func mixBlendMode(_ mode: W3C.SVG.`2`.Rendering.BlendMode) -> SVG._Attributes<Self> {
        attribute("mix-blend-mode", mode.spelling)
    }

    public func isolation(_ isolation: W3C.SVG.`2`.Rendering.Isolation) -> SVG._Attributes<Self> {
        attribute("isolation", isolation.spelling)
    }

    public func pointerEvents(_ events: W3C.SVG.`2`.Interactivity.PointerEvents) -> SVG._Attributes<Self> {
        attribute("pointer-events", events.spelling)
    }

    public func cursor(_ cursor: W3C.SVG.`2`.Interactivity.Cursor) -> SVG._Attributes<Self> {
        attribute("cursor", cursor.spelling)
    }
}

extension SVG.View {

    public func floodColor(_ color: W3C.SVG.`2`.Types.Color) -> SVG._Attributes<Self> {
        attribute("flood-color", color.description)
    }

    public func floodOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("flood-opacity", opacity.description)
    }

    public func lightingColor(_ color: W3C.SVG.`2`.Types.Color) -> SVG._Attributes<Self> {
        attribute("lighting-color", color.description)
    }
}

extension SVG.View {

    public func fontFamily(_ families: W3C.SVG.`2`.Text.Font.Family.List) -> SVG._Attributes<Self> {
        attribute("font-family", families.description)
    }

    public func fontSize(_ size: W3C.SVG.`2`.Text.Font.Size) -> SVG._Attributes<Self> {
        attribute("font-size", size.description)
    }

    public func fontWeight(_ weight: W3C.SVG.`2`.Text.Font.Weight) -> SVG._Attributes<Self> {
        attribute("font-weight", weight.description)
    }

    public func fontStyle(_ style: W3C.SVG.`2`.Text.Font.Style) -> SVG._Attributes<Self> {
        attribute("font-style", style.spelling)
    }

    public func fontVariant(_ variant: W3C.SVG.`2`.Text.Font.Variant) -> SVG._Attributes<Self> {
        attribute("font-variant", variant.spelling)
    }

    public func letterSpacing(_ spacing: W3C.SVG.`2`.Text.Spacing) -> SVG._Attributes<Self> {
        attribute("letter-spacing", spacing.description)
    }

    public func wordSpacing(_ spacing: W3C.SVG.`2`.Text.Spacing) -> SVG._Attributes<Self> {
        attribute("word-spacing", spacing.description)
    }

    public func textDecoration(_ decoration: W3C.SVG.`2`.Text.Decoration) -> SVG._Attributes<Self> {
        attribute("text-decoration", decoration.description)
    }

    public func textAnchor(_ anchor: W3C.SVG.`2`.Text.Anchor) -> SVG._Attributes<Self> {
        attribute("text-anchor", anchor.spelling)
    }

    public func dominantBaseline(_ baseline: W3C.SVG.`2`.Text.Baseline) -> SVG._Attributes<Self> {
        attribute("dominant-baseline", baseline.spelling)
    }
}

extension SVG.View {
    public func `class`<Name: RawRepresentable>(
        _ names: Name...
    ) -> SVG._Attributes<Self> where Name.RawValue == String {
        var value = ""
        for (index, name) in names.enumerated() {
            if index > 0 { value.append(" ") }
            value.append(name.rawValue)
        }
        return attribute("class", value)
    }

    public func `class`(_ names: String...) -> SVG._Attributes<Self> {
        attribute("class", names.joined(separator: " "))
    }
}
