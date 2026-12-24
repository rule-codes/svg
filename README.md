# svg

Use this package when you want to write SVG images in Swift and render them to text.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/svg", branch: "main")`
- `.product(name: "SVG", package: "svg")`
- `.product(name: "SVG ISO 18004", package: "svg")`, which needs `traits: ["ISO_18004"]` on the `.package` line

## Products

- `SVG` (library)
- `SVG ISO 18004` (library)

## Traits

- `ISO_18004`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### SVG

- `Array.Content` (typealias)
- `Optional.Content` (typealias)
- `Renderer.Document.Conditional.Content` (typealias)
- `Renderer.Document.Pair.Content` (typealias)
- `SVG` (enum)
- `SVG.Builder` (typealias)
- `SVG.Context` (struct)
- `SVG.Context.Attributes` (struct)
- `SVG.Context.Attributes.Iterator` (struct)
- `SVG.Context.Configuration` (struct)
- `SVG.Document` (struct)
- `SVG.Element` (struct)
- `SVG.Empty` (struct)
- `SVG.Empty.Content` (typealias)
- `SVG.Erased` (struct)
- `SVG.Erased.Content` (typealias)
- `SVG.Focus` (enum)
- `SVG.Group` (struct)
- `SVG.Raw` (struct)
- `SVG.Raw.Content` (typealias)
- `SVG.Text` (struct)
- `SVG.Text.Content` (typealias)
- `SVG.View` (protocol)
- `SVG.a` (typealias)
- `SVG.animate` (typealias)
- `SVG.animateMotion` (typealias)
- `SVG.animateTransform` (typealias)
- `SVG.circle` (typealias)
- `SVG.clipPath` (typealias)
- `SVG.defs` (typealias)
- `SVG.desc` (typealias)
- `SVG.ellipse` (typealias)
- `SVG.feBlend` (typealias)
- `SVG.feColorMatrix` (typealias)
- `SVG.feComponentTransfer` (typealias)
- `SVG.feComposite` (typealias)
- `SVG.feConvolveMatrix` (typealias)
- `SVG.feDiffuseLighting` (typealias)
- `SVG.feDisplacementMap` (typealias)
- `SVG.feDistantLight` (typealias)
- `SVG.feDropShadow` (typealias)
- `SVG.feFlood` (typealias)
- `SVG.feFuncA` (typealias)
- `SVG.feFuncB` (typealias)
- `SVG.feFuncG` (typealias)
- `SVG.feFuncR` (typealias)
- `SVG.feGaussianBlur` (typealias)
- `SVG.feImage` (typealias)
- `SVG.feMerge` (typealias)
- `SVG.feMergeNode` (typealias)
- `SVG.feMorphology` (typealias)
- `SVG.feOffset` (typealias)
- `SVG.fePointLight` (typealias)
- `SVG.feSpecularLighting` (typealias)
- `SVG.feSpotLight` (typealias)
- `SVG.feTile` (typealias)
- `SVG.feTurbulence` (typealias)
- `SVG.filter` (typealias)
- `SVG.foreignObject` (typealias)
- `SVG.g` (typealias)
- `SVG.image` (typealias)
- `SVG.line` (typealias)
- `SVG.linearGradient` (typealias)
- `SVG.marker` (typealias)
- `SVG.mask` (typealias)
- `SVG.metadata` (typealias)
- `SVG.mpath` (typealias)
- `SVG.path` (typealias)
- `SVG.pattern` (typealias)
- `SVG.polygon` (typealias)
- `SVG.polyline` (typealias)
- `SVG.radialGradient` (typealias)
- `SVG.rect` (typealias)
- `SVG.script` (typealias)
- `SVG.set` (typealias)
- `SVG.stop` (typealias)
- `SVG.style` (typealias)
- `SVG.switch` (typealias)
- `SVG.symbol` (typealias)
- `SVG.text` (typealias)
- `SVG.textPath` (typealias)
- `SVG.title` (typealias)
- `SVG.tspan` (typealias)
- `SVG.use` (typealias)
- `SVG.view` (typealias)
- `svg` (typealias)

### SVG_ISO_18004

- `SVG.Code` (struct)
- `SVG.Plate` (struct)
