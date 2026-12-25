import Product_Macro

extension GitHub.API.Ruleset {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Detail: Hashable, Sendable {
        public let id: UInt64
        public let target: String
        public let enforcement: String
        public let include: [String]
        @Default([])
        public let exclude: [String]
        public let rules: [String]
        public let bypass: String?
    }
}
