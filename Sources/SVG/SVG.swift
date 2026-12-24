public import Renderer_Document
public import W3C_SVG

public enum SVG {}

extension SVG {
    public typealias Builder = Renderer.Document.Builder
}

extension SVG {
    public typealias circle = W3C.SVG.SVGGeometry.Circle

    public typealias rect = W3C.SVG.SVGGeometry.Rectangle

    public typealias ellipse = W3C.SVG.SVGGeometry.Ellipse

    public typealias line = W3C.SVG.Shapes.Line

    public typealias polygon = W3C.SVG.SVGGeometry.Polygon

    public typealias polyline = W3C.SVG.Shapes.Polyline

    public typealias path = W3C.SVG.Paths.Path

    public typealias g = W3C.SVG.Document.Group

    public typealias defs = W3C.SVG.Document.Defs

    public typealias symbol = W3C.SVG.Document.Symbol

    public typealias use = W3C.SVG.Document.Use

    public typealias text = W3C.SVG.Text.Text

    public typealias tspan = W3C.SVG.Text.TSpan

    public typealias linearGradient = W3C.SVG.Paint.Gradient.Linear

    public typealias radialGradient = W3C.SVG.Paint.Gradient.Radial

    public typealias stop = W3C.SVG.Paint.Stop

    public typealias pattern = W3C.SVG.Paint.Pattern

    public typealias clipPath = W3C.SVG.Painting.Clip

    public typealias mask = W3C.SVG.Painting.Mask

    public typealias marker = W3C.SVG.Painting.Marker

    public typealias image = W3C.SVG.Embedded.Image

    public typealias foreignObject = W3C.SVG.Embedded.ForeignObject

    public typealias `switch` = W3C.SVG.Scripting.Switch

    public typealias title = W3C.SVG.Document.Title

    public typealias desc = W3C.SVG.Document.Description

    public typealias metadata = W3C.SVG.Document.Metadata

    public typealias a = W3C.SVG.Linking.Anchor

    public typealias view = W3C.SVG.Linking.View

    public typealias textPath = W3C.SVG.Text.Path

    public typealias style = W3C.SVG.Styling.Style

    public typealias script = W3C.SVG.Scripting.Script

    public typealias filter = W3C.SVG.Filters.Filter

    public typealias feBlend = W3C.SVG.Filters.Blend

    public typealias feColorMatrix = W3C.SVG.Filters.Color.Matrix

    public typealias feComponentTransfer = W3C.SVG.Filters.ComponentTransfer

    public typealias feFuncR = W3C.SVG.Filters.FuncR

    public typealias feFuncG = W3C.SVG.Filters.FuncG

    public typealias feFuncB = W3C.SVG.Filters.FuncB

    public typealias feFuncA = W3C.SVG.Filters.FuncA

    public typealias feComposite = W3C.SVG.Filters.Composite

    public typealias feConvolveMatrix = W3C.SVG.Filters.ConvolveMatrix

    public typealias feDiffuseLighting = W3C.SVG.Filters.DiffuseLighting

    public typealias feSpecularLighting = W3C.SVG.Filters.SpecularLighting

    public typealias feDistantLight = W3C.SVG.Filters.DistantLight

    public typealias fePointLight = W3C.SVG.Filters.PointLight

    public typealias feSpotLight = W3C.SVG.Filters.SpotLight

    public typealias feDisplacementMap = W3C.SVG.Filters.DisplacementMap

    public typealias feDropShadow = W3C.SVG.Filters.DropShadow

    public typealias feFlood = W3C.SVG.Filters.Flood

    public typealias feGaussianBlur = W3C.SVG.Filters.GaussianBlur

    public typealias feImage = W3C.SVG.Filters.Image

    public typealias feMerge = W3C.SVG.Filters.Merge

    public typealias feMergeNode = W3C.SVG.Filters.MergeNode

    public typealias feMorphology = W3C.SVG.Filters.Morphology

    public typealias feOffset = W3C.SVG.Filters.Offset

    public typealias feTile = W3C.SVG.Filters.Tile

    public typealias feTurbulence = W3C.SVG.Filters.Turbulence

    public typealias animate = W3C.SVG.Animation.Animate

    public typealias set = W3C.SVG.Animation.Set

    public typealias animateMotion = W3C.SVG.Animation.Motion

    public typealias animateTransform = W3C.SVG.Animation.Transform

    public typealias mpath = W3C.SVG.Animation.MPath
}

public typealias svg = W3C.SVG.Document.SVG
