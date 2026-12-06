import SVG_Render
import W3C_SVG

/// The namespace of SVG drawings: the elements of SVG 2 and the vocabulary that renders them.
public enum SVG {}

extension SVG {
    public typealias View = SVG_Render::SVG_Render.View

    public typealias Builder = Renderer.Document.Builder

    public typealias Context = SVG_Render::SVG_Render.Context

    public typealias Focus = SVG_Render::SVG_Render.Focus

    public typealias Element<Content: SVG_Render::SVG_Render.View> = SVG_Render::SVG_Render.Element<Content>

    public typealias Empty = SVG_Render::SVG_Render.Empty

    public typealias Erased = SVG_Render::SVG_Render.Erased

    public typealias Group<Content: SVG_Render::SVG_Render.View> = SVG_Render::SVG_Render.Group<Content>

    public typealias Raw = SVG_Render::SVG_Render.Raw

    public typealias Text = SVG_Render::SVG_Render.Text

    public typealias _Attributes<Content: SVG_Render::SVG_Render.View> = SVG_Render::SVG_Render._Attributes<Content>
}

extension SVG {
    public typealias circle = W3C.SVG.`2`.SVGGeometry.Circle

    public typealias rect = W3C.SVG.`2`.SVGGeometry.Rectangle

    public typealias ellipse = W3C.SVG.`2`.SVGGeometry.Ellipse

    public typealias line = W3C.SVG.`2`.Shapes.Line

    public typealias polygon = W3C.SVG.`2`.SVGGeometry.Polygon

    public typealias polyline = W3C.SVG.`2`.Shapes.Polyline

    public typealias path = W3C.SVG.`2`.Paths.Path

    public typealias g = W3C.SVG.`2`.Document.Group

    public typealias defs = W3C.SVG.`2`.Document.Defs

    public typealias symbol = W3C.SVG.`2`.Document.Symbol

    public typealias use = W3C.SVG.`2`.Document.Use

    public typealias text = W3C.SVG.`2`.Text.Text

    public typealias tspan = W3C.SVG.`2`.Text.TSpan

    public typealias linearGradient = W3C.SVG.`2`.Paint.Gradient.Linear

    public typealias radialGradient = W3C.SVG.`2`.Paint.Gradient.Radial

    public typealias stop = W3C.SVG.`2`.Paint.Stop

    public typealias pattern = W3C.SVG.`2`.Paint.Pattern

    public typealias clipPath = W3C.SVG.`2`.Painting.Clip

    public typealias mask = W3C.SVG.`2`.Painting.Mask

    public typealias marker = W3C.SVG.`2`.Painting.Marker

    public typealias image = W3C.SVG.`2`.Embedded.Image

    public typealias foreignObject = W3C.SVG.`2`.Embedded.ForeignObject

    public typealias `switch` = W3C.SVG.`2`.Scripting.Switch

    public typealias title = W3C.SVG.`2`.Document.Title

    public typealias desc = W3C.SVG.`2`.Document.Description

    public typealias metadata = W3C.SVG.`2`.Document.Metadata

    public typealias a = W3C.SVG.`2`.Linking.Anchor

    public typealias view = W3C.SVG.`2`.Linking.View

    public typealias textPath = W3C.SVG.`2`.Text.Path

    public typealias style = W3C.SVG.`2`.Styling.Style

    public typealias script = W3C.SVG.`2`.Scripting.Script

    public typealias filter = W3C.SVG.`2`.Filters.Filter

    public typealias feBlend = W3C.SVG.`2`.Filters.Blend

    public typealias feColorMatrix = W3C.SVG.`2`.Filters.Color.Matrix

    public typealias feComponentTransfer = W3C.SVG.`2`.Filters.ComponentTransfer

    public typealias feFuncR = W3C.SVG.`2`.Filters.FuncR

    public typealias feFuncG = W3C.SVG.`2`.Filters.FuncG

    public typealias feFuncB = W3C.SVG.`2`.Filters.FuncB

    public typealias feFuncA = W3C.SVG.`2`.Filters.FuncA

    public typealias feComposite = W3C.SVG.`2`.Filters.Composite

    public typealias feConvolveMatrix = W3C.SVG.`2`.Filters.ConvolveMatrix

    public typealias feDiffuseLighting = W3C.SVG.`2`.Filters.DiffuseLighting

    public typealias feSpecularLighting = W3C.SVG.`2`.Filters.SpecularLighting

    public typealias feDistantLight = W3C.SVG.`2`.Filters.DistantLight

    public typealias fePointLight = W3C.SVG.`2`.Filters.PointLight

    public typealias feSpotLight = W3C.SVG.`2`.Filters.SpotLight

    public typealias feDisplacementMap = W3C.SVG.`2`.Filters.DisplacementMap

    public typealias feDropShadow = W3C.SVG.`2`.Filters.DropShadow

    public typealias feFlood = W3C.SVG.`2`.Filters.Flood

    public typealias feGaussianBlur = W3C.SVG.`2`.Filters.GaussianBlur

    public typealias feImage = W3C.SVG.`2`.Filters.Image

    public typealias feMerge = W3C.SVG.`2`.Filters.Merge

    public typealias feMergeNode = W3C.SVG.`2`.Filters.MergeNode

    public typealias feMorphology = W3C.SVG.`2`.Filters.Morphology

    public typealias feOffset = W3C.SVG.`2`.Filters.Offset

    public typealias feTile = W3C.SVG.`2`.Filters.Tile

    public typealias feTurbulence = W3C.SVG.`2`.Filters.Turbulence

    public typealias animate = W3C.SVG.`2`.Animation.Animate

    public typealias set = W3C.SVG.`2`.Animation.Set

    public typealias animateMotion = W3C.SVG.`2`.Animation.Motion

    public typealias animateTransform = W3C.SVG.`2`.Animation.Transform

    public typealias mpath = W3C.SVG.`2`.Animation.MPath
}

public typealias svg = W3C.SVG.`2`.Document.SVG
