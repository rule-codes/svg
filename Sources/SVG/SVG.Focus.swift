extension SVG {
    // UNFROZEN: the kinds of tabindex; an explicit order can come as a new case.
    public enum Focus: Sendable, Equatable {
        case sequential
        case programmatic
    }
}

extension SVG.Focus {
    var index: String {
        switch self {
        case .sequential: "0"
        case .programmatic: "-1"
        }
    }
}
