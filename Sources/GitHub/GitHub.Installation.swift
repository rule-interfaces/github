public import Tagged

extension GitHub {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Installation: Equatable, Hashable, Sendable {
        public let id: ID

        public init(id: ID) {
            self.id = id
        }
    }
}

extension GitHub.Installation {
    public typealias ID = Tagged<GitHub.Installation, UInt64>
}
