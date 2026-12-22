extension GitHub.Traversal {
    // UNFROZEN: errors gain cases as the client grows.
    public enum Error: Swift.Error, Sendable, Equatable {
        case cycle
        case items
        case pages
        case repeated(String)
    }
}

extension GitHub.Traversal.Error: Swift.Hashable {}
