extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API request; more of its fields may be sent.
    public struct Change: Hashable, Sendable {
        public let security: Security

        public init(security: Security) {
            self.security = security
        }
    }
}
