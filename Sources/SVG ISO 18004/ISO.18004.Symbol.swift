#if ISO_18004
    public import ISO_18004
    public import SVG

    extension ISO.`18004`.Symbol {
        /// The symbol as a standalone SVG document of its dark modules.
        public var drawing: SVG.Code { SVG.Code(self) }

        /// The symbol on a light plate.
        public var plate: SVG.Plate { SVG.Plate(self) }
    }
#endif
