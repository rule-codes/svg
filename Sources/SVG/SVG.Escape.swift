import ASCII
import Byte

extension SVG {
    enum Escape {}
}

extension SVG.Escape {
    static let quotation: [Byte] = [
        Byte(bitPattern: ASCII.Character.Graphic.ampersand),
        Byte(bitPattern: ASCII.Character.Graphic.q),
        Byte(bitPattern: ASCII.Character.Graphic.u),
        Byte(bitPattern: ASCII.Character.Graphic.o),
        Byte(bitPattern: ASCII.Character.Graphic.t),
        Byte(bitPattern: ASCII.Character.Graphic.semicolon),
    ]

    static let apostrophe: [Byte] = [
        Byte(bitPattern: ASCII.Character.Graphic.ampersand),
        Byte(bitPattern: ASCII.Character.Graphic.a),
        Byte(bitPattern: ASCII.Character.Graphic.p),
        Byte(bitPattern: ASCII.Character.Graphic.o),
        Byte(bitPattern: ASCII.Character.Graphic.s),
        Byte(bitPattern: ASCII.Character.Graphic.semicolon),
    ]

    static let ampersand: [Byte] = [
        Byte(bitPattern: ASCII.Character.Graphic.ampersand),
        Byte(bitPattern: ASCII.Character.Graphic.a),
        Byte(bitPattern: ASCII.Character.Graphic.m),
        Byte(bitPattern: ASCII.Character.Graphic.p),
        Byte(bitPattern: ASCII.Character.Graphic.semicolon),
    ]

    static let less: [Byte] = [
        Byte(bitPattern: ASCII.Character.Graphic.ampersand),
        Byte(bitPattern: ASCII.Character.Graphic.l),
        Byte(bitPattern: ASCII.Character.Graphic.t),
        Byte(bitPattern: ASCII.Character.Graphic.semicolon),
    ]

    static let greater: [Byte] = [
        Byte(bitPattern: ASCII.Character.Graphic.ampersand),
        Byte(bitPattern: ASCII.Character.Graphic.g),
        Byte(bitPattern: ASCII.Character.Graphic.t),
        Byte(bitPattern: ASCII.Character.Graphic.semicolon),
    ]
}
