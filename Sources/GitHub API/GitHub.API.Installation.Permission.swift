extension GitHub.API.Installation {
    @frozen public struct Permission: Sendable, Equatable, Hashable, Comparable {
        public let name: String
        public let level: String

        public init(name: String, level: String) {
            self.name = name
            self.level = level
        }
    }
}

extension GitHub.API.Installation.Permission {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.name == rhs.name ? lhs.level < rhs.level : lhs.name < rhs.name
    }
}
