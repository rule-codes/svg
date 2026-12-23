extension SVG.Context.Attributes {

    public struct Iterator: Sendable {
        var first: (key: String, value: String)?

        var rest: Swift.IndexingIterator<[(key: String, value: String)]>
    }
}

extension SVG.Context.Attributes.Iterator: Swift.IteratorProtocol {

    public mutating func next() -> (key: String, value: String)? {
        if let entry = first {
            first = nil
            return entry
        }
        return rest.next()
    }
}
