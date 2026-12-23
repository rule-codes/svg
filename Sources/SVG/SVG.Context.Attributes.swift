extension SVG.Context {

    public struct Attributes: Sendable {

        var first: (key: String, value: String)?

        var rest: [(key: String, value: String)]

        public init() {
            self.first = nil
            self.rest = []
        }
    }
}

extension SVG.Context.Attributes {

    public var isEmpty: Bool { first == nil }

    public var count: Int { first == nil ? 0 : 1 + rest.count }

    public subscript(name: String) -> String? {
        if let first, first.key == name {
            return first.value
        }
        for entry in rest where entry.key == name {
            return entry.value
        }
        return nil
    }

    public mutating func set(_ name: String, _ value: String) {
        guard let current = first else {
            first = (key: name, value: value)
            return
        }
        if current.key == name {
            first = (key: name, value: value)
            return
        }
        var index = 0
        while index < rest.count {
            if rest[index].key == name {
                rest[index].value = value
                return
            }
            index += 1
        }
        rest.append((key: name, value: value))
    }

    public mutating func removeAll() {
        first = nil
        rest.removeAll()
    }
}

extension SVG.Context.Attributes: Swift.Sequence {

    public func makeIterator() -> Iterator {
        Iterator(first: first, rest: rest.makeIterator())
    }

    public var underestimatedCount: Int { count }
}
