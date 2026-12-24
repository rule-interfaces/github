extension GitHub.API.Ruleset {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Bypass: Hashable, Sendable {
        public let actor: UInt64?
        public let type: String
        public let mode: String

        public init(actor: UInt64?, type: String, mode: String = "always") {
            self.actor = actor
            self.type = type
            self.mode = mode
        }
    }
}
