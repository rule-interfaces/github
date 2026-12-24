extension GitHub.API.Ruleset {
    // UNFROZEN: a GitHub API request; more of its fields may be sent.
    public struct Draft: Hashable, Sendable {
        public let name: String
        public let target: String
        public let enforcement: String
        public let refs: [String]
        public let repositories: [String]?
        public let rules: [String]
        public let bypass: [Bypass]

        public init(
            name: String,
            target: String,
            enforcement: String = "active",
            refs: [String],
            repositories: [String]? = nil,
            rules: [String],
            bypass: [Bypass] = []
        ) {
            self.name = name
            self.target = target
            self.enforcement = enforcement
            self.refs = refs
            self.repositories = repositories
            self.rules = rules
            self.bypass = bypass
        }
    }
}
