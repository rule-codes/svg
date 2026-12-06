#if ISO_18004
    import ISO_18004
    import SVG_ISO_18004
    import Testing

    extension SVG.Plate {
        @Suite
        struct Test {
            @Test
            func `The plate paints a white rectangle under the black modules`() throws {
                let symbol = try SVG.Code.Test.symbol("HELLO")
                let rendered = String(symbol.plate)
                #expect(rendered.hasPrefix("<svg"))
                #expect(rendered.contains("aria-hidden=\"true\""))
                #expect(rendered.contains("focusable=\"false\""))
                #expect(rendered.contains("shape-rendering=\"crispEdges\""))
                let plate = try #require(rendered.ranges(of: "<rect").first)
                let modules = try #require(rendered.ranges(of: "<path").first)
                #expect(plate.lowerBound < modules.lowerBound)
                #expect(try #require(rendered.ranges(of: "aria-hidden").first).lowerBound < plate.lowerBound)
                #expect(rendered.contains("width=\"29\""))
                #expect(rendered.contains("fill=\"#fff\""))
                #expect(rendered.contains("fill=\"#000\""))
                #expect(rendered.contains(" d=\"M4 4h7v1h-7z"))
            }
        }
    }
#endif
