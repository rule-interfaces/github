extension GitHub {
    // UNFROZEN: the names are GitHub's own open list (Linguist); more of them may appear.
    public struct Language: Equatable, Hashable, Sendable {
        public let name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension GitHub.Language: CustomStringConvertible {
    public var description: String { name }
}
