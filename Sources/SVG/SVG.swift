import SVG_Render
import W3C_SVG

extension SVG_Render::SVG {
    public typealias circle = W3C.SVG.`2`.Shapes.Circle

    public typealias rect = W3C.SVG.`2`.Shapes.Rectangle

    public typealias ellipse = W3C.SVG.`2`.Shapes.Ellipse

    public typealias line = W3C.SVG.`2`.Shapes.Line

    public typealias polygon = W3C.SVG.`2`.Shapes.Polygon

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

@available(*, deprecated, renamed: "SVG.circle")
public typealias circle = SVG_Render::SVG.circle

@available(*, deprecated, renamed: "SVG.rect")
public typealias rect = SVG_Render::SVG.rect

@available(*, deprecated, renamed: "SVG.ellipse")
public typealias ellipse = SVG_Render::SVG.ellipse

@available(*, deprecated, renamed: "SVG.line")
public typealias line = SVG_Render::SVG.line

@available(*, deprecated, renamed: "SVG.polygon")
public typealias polygon = SVG_Render::SVG.polygon

@available(*, deprecated, renamed: "SVG.polyline")
public typealias polyline = SVG_Render::SVG.polyline

@available(*, deprecated, renamed: "SVG.path")
public typealias path = SVG_Render::SVG.path

@available(*, deprecated, renamed: "SVG.g")
public typealias g = SVG_Render::SVG.g

@available(*, deprecated, renamed: "SVG.defs")
public typealias defs = SVG_Render::SVG.defs

@available(*, deprecated, renamed: "SVG.symbol")
public typealias symbol = SVG_Render::SVG.symbol

@available(*, deprecated, renamed: "SVG.use")
public typealias use = SVG_Render::SVG.use

@available(*, deprecated, renamed: "SVG.text")
public typealias text = SVG_Render::SVG.text

@available(*, deprecated, renamed: "SVG.tspan")
public typealias tspan = SVG_Render::SVG.tspan

@available(*, deprecated, renamed: "SVG.linearGradient")
public typealias linearGradient = SVG_Render::SVG.linearGradient

@available(*, deprecated, renamed: "SVG.radialGradient")
public typealias radialGradient = SVG_Render::SVG.radialGradient

@available(*, deprecated, renamed: "SVG.stop")
public typealias stop = SVG_Render::SVG.stop

@available(*, deprecated, renamed: "SVG.pattern")
public typealias pattern = SVG_Render::SVG.pattern

@available(*, deprecated, renamed: "SVG.clipPath")
public typealias clipPath = SVG_Render::SVG.clipPath

@available(*, deprecated, renamed: "SVG.mask")
public typealias mask = SVG_Render::SVG.mask

@available(*, deprecated, renamed: "SVG.marker")
public typealias marker = SVG_Render::SVG.marker

@available(*, deprecated, renamed: "SVG.image")
public typealias image = SVG_Render::SVG.image

@available(*, deprecated, renamed: "SVG.foreignObject")
public typealias foreignObject = SVG_Render::SVG.foreignObject

@available(*, deprecated, renamed: "SVG.switch")
public typealias `switch` = SVG_Render::SVG.`switch`

@available(*, deprecated, renamed: "SVG.title")
public typealias title = SVG_Render::SVG.title

@available(*, deprecated, renamed: "SVG.desc")
public typealias desc = SVG_Render::SVG.desc

@available(*, deprecated, renamed: "SVG.metadata")
public typealias metadata = SVG_Render::SVG.metadata

@available(*, deprecated, renamed: "SVG.a")
public typealias a = SVG_Render::SVG.a

@available(*, deprecated, renamed: "SVG.view")
public typealias view = SVG_Render::SVG.view

@available(*, deprecated, renamed: "SVG.textPath")
public typealias textPath = SVG_Render::SVG.textPath

@available(*, deprecated, renamed: "SVG.style")
public typealias style = SVG_Render::SVG.style

@available(*, deprecated, renamed: "SVG.script")
public typealias script = SVG_Render::SVG.script

@available(*, deprecated, renamed: "SVG.filter")
public typealias filter = SVG_Render::SVG.filter

@available(*, deprecated, renamed: "SVG.feBlend")
public typealias feBlend = SVG_Render::SVG.feBlend

@available(*, deprecated, renamed: "SVG.feColorMatrix")
public typealias feColorMatrix = SVG_Render::SVG.feColorMatrix

@available(*, deprecated, renamed: "SVG.feComponentTransfer")
public typealias feComponentTransfer = SVG_Render::SVG.feComponentTransfer

@available(*, deprecated, renamed: "SVG.feFuncR")
public typealias feFuncR = SVG_Render::SVG.feFuncR

@available(*, deprecated, renamed: "SVG.feFuncG")
public typealias feFuncG = SVG_Render::SVG.feFuncG

@available(*, deprecated, renamed: "SVG.feFuncB")
public typealias feFuncB = SVG_Render::SVG.feFuncB

@available(*, deprecated, renamed: "SVG.feFuncA")
public typealias feFuncA = SVG_Render::SVG.feFuncA

@available(*, deprecated, renamed: "SVG.feComposite")
public typealias feComposite = SVG_Render::SVG.feComposite

@available(*, deprecated, renamed: "SVG.feConvolveMatrix")
public typealias feConvolveMatrix = SVG_Render::SVG.feConvolveMatrix

@available(*, deprecated, renamed: "SVG.feDiffuseLighting")
public typealias feDiffuseLighting = SVG_Render::SVG.feDiffuseLighting

@available(*, deprecated, renamed: "SVG.feSpecularLighting")
public typealias feSpecularLighting = SVG_Render::SVG.feSpecularLighting

@available(*, deprecated, renamed: "SVG.feDistantLight")
public typealias feDistantLight = SVG_Render::SVG.feDistantLight

@available(*, deprecated, renamed: "SVG.fePointLight")
public typealias fePointLight = SVG_Render::SVG.fePointLight

@available(*, deprecated, renamed: "SVG.feSpotLight")
public typealias feSpotLight = SVG_Render::SVG.feSpotLight

@available(*, deprecated, renamed: "SVG.feDisplacementMap")
public typealias feDisplacementMap = SVG_Render::SVG.feDisplacementMap

@available(*, deprecated, renamed: "SVG.feDropShadow")
public typealias feDropShadow = SVG_Render::SVG.feDropShadow

@available(*, deprecated, renamed: "SVG.feFlood")
public typealias feFlood = SVG_Render::SVG.feFlood

@available(*, deprecated, renamed: "SVG.feGaussianBlur")
public typealias feGaussianBlur = SVG_Render::SVG.feGaussianBlur

@available(*, deprecated, renamed: "SVG.feImage")
public typealias feImage = SVG_Render::SVG.feImage

@available(*, deprecated, renamed: "SVG.feMerge")
public typealias feMerge = SVG_Render::SVG.feMerge

@available(*, deprecated, renamed: "SVG.feMergeNode")
public typealias feMergeNode = SVG_Render::SVG.feMergeNode

@available(*, deprecated, renamed: "SVG.feMorphology")
public typealias feMorphology = SVG_Render::SVG.feMorphology

@available(*, deprecated, renamed: "SVG.feOffset")
public typealias feOffset = SVG_Render::SVG.feOffset

@available(*, deprecated, renamed: "SVG.feTile")
public typealias feTile = SVG_Render::SVG.feTile

@available(*, deprecated, renamed: "SVG.feTurbulence")
public typealias feTurbulence = SVG_Render::SVG.feTurbulence

@available(*, deprecated, renamed: "SVG.animate")
public typealias animate = SVG_Render::SVG.animate

@available(*, deprecated, renamed: "SVG.set")
public typealias set = SVG_Render::SVG.set

@available(*, deprecated, renamed: "SVG.animateMotion")
public typealias animateMotion = SVG_Render::SVG.animateMotion

@available(*, deprecated, renamed: "SVG.animateTransform")
public typealias animateTransform = SVG_Render::SVG.animateTransform

@available(*, deprecated, renamed: "SVG.mpath")
public typealias mpath = SVG_Render::SVG.mpath
