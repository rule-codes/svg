#if ISO_18004
    public import ISO_18004
    public import SVG

    extension ISO.`18004`.Symbol {
        public var drawing: SVG.Code { SVG.Code(self) }

        public var plate: SVG.Plate { SVG.Plate(self) }
    }
#endif
