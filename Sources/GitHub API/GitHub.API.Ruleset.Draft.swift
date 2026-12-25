import Product_Macro

extension GitHub.API.Ruleset {
    // UNFROZEN: a GitHub API request; more of its fields may be sent.
    @Memberwise
    public struct Draft: Hashable, Sendable {
        public let name: String
        public let target: String
        @Default("active")
        public let enforcement: String
        public let refs: [String]
        @Default(nil)
        public let repositories: [String]?
        public let rules: [String]
        @Default([])
        public let bypass: [Bypass]
    }
}
