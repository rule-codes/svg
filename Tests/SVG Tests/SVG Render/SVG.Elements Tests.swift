import Byte
import IETF_RFC_3987
import SVG
import Testing

private func render(_ view: some SVG.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite
struct `Elements Tests` {

    @Test
    func `documents write each field under its own name`() throws {
        let reference = try IETF.RFC.`3987`.IRI.Reference("#a")
        #expect(render(W3C.SVG.`2`.Document.Defs()) == ##"<defs></defs>"##)
        #expect(render(W3C.SVG.`2`.Document.Group(id: "a")) == ##"<g id="a"></g>"##)
        #expect(render(W3C.SVG.`2`.Document.Metadata(id: "a")) == ##"<metadata id="a"></metadata>"##)
        #expect(
            render(
                W3C.SVG.`2`.Document.SVG(x: 1, y: 2, width: 3, height: 4, viewBox: .init(minX: 0, minY: 0, width: 10, height: 20), preserveAspectRatio: .xMidYMidSlice)
            )
                == ##"<svg preserveAspectRatio="xMidYMid slice" viewBox="0 0 10 20" height="4" width="3" y="2" x="1"></svg>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Document.Symbol(id: "a", x: 1, y: 2, width: 3, height: 4, viewBox: .init(minX: 0, minY: 0, width: 10, height: 20), refX: 5, refY: 6, preserveAspectRatio: .xMidYMidSlice)
            )
                == ##"<symbol preserveAspectRatio="xMidYMid slice" refY="6" refX="5" viewBox="0 0 10 20" height="4" width="3" y="2" x="1" id="a"></symbol>"##
        )
        #expect(render(W3C.SVG.`2`.Document.Use(href: reference, x: 1, y: 2, width: 3, height: 4)) == ##"<use height="4" width="3" y="2" x="1" href="#a"></use>"##)
        #expect(render(W3C.SVG.`2`.Embedded.ForeignObject(x: 1, y: 2, width: 3, height: 4)) == ##"<foreignObject height="4" width="3" y="2" x="1"></foreignObject>"##)
        #expect(
            render(
                W3C.SVG.`2`.Embedded.Image(x: 1, y: 2, width: 3, height: 4, href: reference, preserveAspectRatio: .xMidYMidSlice)
            )
                == ##"<image preserveAspectRatio="xMidYMid slice" href="#a" height="4" width="3" y="2" x="1"></image>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Linking.Anchor(href: reference, target: "_top", download: "a.svg", ping: "/p", rel: "help", hreflang: "nl", type: "text/html", referrerpolicy: "origin")
            )
                == ##"<a referrerpolicy="origin" type="text/html" hreflang="nl" rel="help" ping="/p" download="a.svg" target="_top" href="#a"></a>"##
        )
        #expect(render(W3C.SVG.`2`.Scripting.Switch()) == ##"<switch></switch>"##)
    }

    @Test
    func `filters write each field under its own name`() throws {
        let reference = try IETF.RFC.`3987`.IRI.Reference("#a")
        #expect(render(W3C.SVG.`2`.Filters.Blend(in: .sourceGraphic, in2: "b", mode: .multiply, result: "r")) == ##"<feBlend result="r" mode="multiply" in2="b" in="SourceGraphic"></feBlend>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.Color.Matrix(in: .sourceGraphic, type: .saturate, values: [0.5], result: "r")
            )
                == ##"<feColorMatrix result="r" values="0.5" type="saturate" in="SourceGraphic"></feColorMatrix>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.ComponentTransfer(in: .sourceGraphic, result: "r")) == ##"<feComponentTransfer result="r" in="SourceGraphic"></feComponentTransfer>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.ConvolveMatrix(
                    in: .sourceGraphic,
                    order: 3,
                    kernelMatrix: [1, 0, 1],
                    divisor: 2,
                    bias: 0.5,
                    targetX: 1,
                    targetY: 2,
                    edgeMode: .wrap,
                    preserveAlpha: true,
                    result: "r"
                )
            )
                == ##"<feConvolveMatrix result="r" preserveAlpha="true" edgeMode="wrap" targetY="2" targetX="1" bias="0.5" divisor="2" kernelMatrix="1 0 1" order="3" in="SourceGraphic"></feConvolveMatrix>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.ConvolveMatrix(preserveAlpha: false)) == ##"<feConvolveMatrix preserveAlpha="false"></feConvolveMatrix>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.DiffuseLighting(in: .sourceGraphic, surfaceScale: 1, diffuseConstant: 2, result: "r")
            )
                == ##"<feDiffuseLighting result="r" diffuseConstant="2" surfaceScale="1" in="SourceGraphic"></feDiffuseLighting>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Filters.DisplacementMap(in: .sourceGraphic, in2: "b", scale: 3, xChannelSelector: .r, yChannelSelector: .a, result: "r")
            )
                == ##"<feDisplacementMap result="r" yChannelSelector="A" xChannelSelector="R" scale="3" in2="b" in="SourceGraphic"></feDisplacementMap>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.DistantLight(azimuth: 1, elevation: 2)) == ##"<feDistantLight elevation="2" azimuth="1"></feDistantLight>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.DropShadow(in: .sourceGraphic, dx: 1, dy: 2, stdDeviation: 3, floodColor: .named("red"), floodOpacity: 0.5, result: "r")
            )
                == ##"<feDropShadow result="r" flood-opacity="0.5" flood-color="red" stdDeviation="3" dy="2" dx="1" in="SourceGraphic"></feDropShadow>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Filters.Filter(id: "a", x: 1, y: 2, width: 3, height: 4, filterUnits: .userSpaceOnUse, primitiveUnits: .objectBoundingBox)
            )
                == ##"<filter primitiveUnits="objectBoundingBox" filterUnits="userSpaceOnUse" height="4" width="3" y="2" x="1" id="a"></filter>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.Flood(floodColor: .named("red"), floodOpacity: 0.5, result: "r")) == ##"<feFlood result="r" flood-opacity="0.5" flood-color="red"></feFlood>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.GaussianBlur(in: .sourceGraphic, stdDeviation: 3, edgeMode: .duplicate, result: "r")
            )
                == ##"<feGaussianBlur result="r" edgeMode="duplicate" stdDeviation="3" in="SourceGraphic"></feGaussianBlur>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Filters.Image(href: reference, preserveAspectRatio: .xMidYMidSlice, result: "r")
            )
                == ##"<feImage result="r" preserveAspectRatio="xMidYMid slice" href="#a"></feImage>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.Merge(result: "r")) == ##"<feMerge result="r"></feMerge>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.Morphology(in: .sourceGraphic, operator: .dilate, radius: 2, result: "r")
            )
                == ##"<feMorphology result="r" radius="2" operator="dilate" in="SourceGraphic"></feMorphology>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.PointLight(x: 1, y: 2, z: 3)) == ##"<fePointLight z="3" y="2" x="1"></fePointLight>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.SpecularLighting(in: .sourceGraphic, surfaceScale: 1, specularConstant: 2, specularExponent: 3, result: "r")
            )
                == ##"<feSpecularLighting result="r" specularExponent="3" specularConstant="2" surfaceScale="1" in="SourceGraphic"></feSpecularLighting>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Filters.SpotLight(x: 1, y: 2, z: 3, pointsAtX: 4, pointsAtY: 5, pointsAtZ: 6, specularExponent: 7, limitingConeAngle: 8)
            )
                == ##"<feSpotLight limitingConeAngle="8" specularExponent="7" pointsAtZ="6" pointsAtY="5" pointsAtX="4" z="3" y="2" x="1"></feSpotLight>"##
        )
        #expect(render(W3C.SVG.`2`.Filters.Tile(in: .sourceGraphic, result: "r")) == ##"<feTile result="r" in="SourceGraphic"></feTile>"##)
        #expect(
            render(
                W3C.SVG.`2`.Filters.Turbulence(baseFrequency: 0.5, numOctaves: 2, seed: 3, stitchTiles: .stitch, type: .fractalNoise, result: "r")
            )
                == ##"<feTurbulence result="r" type="fractalNoise" stitchTiles="stitch" seed="3" numOctaves="2" baseFrequency="0.5"></feTurbulence>"##
        )
    }

    @Test
    func `paint servers, clips, masks and markers write each field under its own name`() throws {
        let reference = try IETF.RFC.`3987`.IRI.Reference("#a")
        #expect(
            render(
                W3C.SVG.`2`.Paint.Gradient.Linear(id: "a", x1: 1, y1: 2, x2: 3, y2: 4, href: reference, gradientUnits: .userSpaceOnUse, gradientTransform: [.rotate(angle: 45)], spreadMethod: .reflect)
            )
                == ##"<linearGradient spreadMethod="reflect" gradientTransform="rotate(45)" gradientUnits="userSpaceOnUse" href="#a" y2="4" x2="3" y1="2" x1="1" id="a"></linearGradient>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Paint.Gradient.Radial(
                    id: "a",
                    cx: 1,
                    cy: 2,
                    r: 3,
                    fx: 4,
                    fy: 5,
                    fr: 6,
                    href: reference,
                    gradientUnits: .userSpaceOnUse,
                    gradientTransform: [.rotate(angle: 45)],
                    spreadMethod: .reflect
                )
            )
                == ##"<radialGradient spreadMethod="reflect" gradientTransform="rotate(45)" gradientUnits="userSpaceOnUse" href="#a" fr="6" fy="5" fx="4" r="3" cy="2" cx="1" id="a"></radialGradient>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Paint.Pattern(
                    id: "a",
                    x: 1,
                    y: 2,
                    width: 3,
                    height: 4,
                    viewBox: .init(minX: 0, minY: 0, width: 10, height: 20),
                    href: reference,
                    patternUnits: .userSpaceOnUse,
                    patternContentUnits: .objectBoundingBox,
                    patternTransform: [.rotate(angle: 45)],
                    preserveAspectRatio: .xMidYMidSlice
                )
            )
                == ##"<pattern preserveAspectRatio="xMidYMid slice" patternTransform="rotate(45)" patternContentUnits="objectBoundingBox" patternUnits="userSpaceOnUse" href="#a" viewBox="0 0 10 20" height="4" width="3" y="2" x="1" id="a"></pattern>"##
        )
        #expect(render(W3C.SVG.`2`.Painting.Clip(id: "a", clipPathUnits: .objectBoundingBox)) == ##"<clipPath clipPathUnits="objectBoundingBox" id="a"></clipPath>"##)
        #expect(
            render(
                W3C.SVG.`2`.Painting.Marker(
                    id: "a",
                    viewBox: .init(minX: 0, minY: 0, width: 10, height: 20),
                    refX: 1,
                    refY: 2,
                    markerWidth: 3,
                    markerHeight: 4,
                    orient: "auto",
                    markerUnits: .strokeWidth,
                    preserveAspectRatio: .xMidYMidSlice
                )
            )
                == ##"<marker preserveAspectRatio="xMidYMid slice" markerUnits="strokeWidth" orient="auto" markerHeight="4" markerWidth="3" refY="2" refX="1" viewBox="0 0 10 20" id="a"></marker>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Painting.Mask(id: "a", x: 1, y: 2, width: 3, height: 4, maskUnits: .userSpaceOnUse, maskContentUnits: .objectBoundingBox)
            )
                == ##"<mask maskContentUnits="objectBoundingBox" maskUnits="userSpaceOnUse" height="4" width="3" y="2" x="1" id="a"></mask>"##
        )
    }

    @Test
    func `paths, text and animations write each field under its own name`() throws {
        let reference = try IETF.RFC.`3987`.IRI.Reference("#a")
        #expect(render(W3C.SVG.`2`.Paths.Path(d: "M0,0 L1,1", fillRule: .evenodd)) == ##"<path fill-rule="evenodd" d="M0,0 L1,1"></path>"##)
        #expect(render(W3C.SVG.`2`.Shapes.Polyline(points: "0,0 1,1")) == ##"<polyline points="0,0 1,1"></polyline>"##)
        #expect(
            render(
                W3C.SVG.`2`.Text.Path(href: reference, startOffset: 1, method: .stretch, spacing: .exact, side: .left)
            )
                == ##"<textPath side="left" spacing="exact" method="stretch" startOffset="1" href="#a"></textPath>"##
        )
        #expect(
            render(
                W3C.SVG.`2`.Animation.Set(
                    attributeName: "x",
                    to: "5",
                    href: reference,
                    begin: "click",
                    dur: .seconds(2),
                    end: "9s",
                    min: .seconds(1),
                    max: .seconds(3),
                    restart: .whenNotActive,
                    repeatCount: .indefinite,
                    repeatDur: .seconds(8),
                    fill: .freeze
                )
            )
                == ##"<set begin="click" dur="2s" end="9s" min="1s" max="3s" restart="whenNotActive" repeatCount="indefinite" repeatDur="8s" fill="freeze" href="#a" to="5" attributeName="x"></set>"##
        )
        #expect(
            render(W3C.SVG.`2`.Animation.Animate(calcMode: .linear, by: "5", additive: .sum, accumulate: .sum)) == ##"<animate calcMode="linear" by="5" additive="sum" accumulate="sum"></animate>"##
        )
    }
}
