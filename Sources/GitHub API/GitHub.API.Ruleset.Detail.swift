extension GitHub.API.Ruleset {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Detail: Hashable, Sendable {
        public let id: UInt64
        public let target: String
        public let enforcement: String
        public let include: [String]
        public let exclude: [String]
        public let rules: [String]
        public let bypass: String?

        public init(
            id: UInt64,
            target: String,
            enforcement: String,
            include: [String],
            exclude: [String] = [],
            rules: [String],
            bypass: String?
        ) {
            self.id = id
            self.target = target
            self.enforcement = enforcement
            self.include = include
            self.exclude = exclude
            self.rules = rules
            self.bypass = bypass
        }
    }
}
