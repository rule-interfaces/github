public import Tagged

extension GitHub.API {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Installation: Equatable, Hashable, Sendable {
        public let id: ID

        public init(id: ID) {
            self.id = id
        }
    }
}

extension GitHub.API.Installation {
    public typealias ID = Tagged<GitHub.API.Installation, UInt64>
}
