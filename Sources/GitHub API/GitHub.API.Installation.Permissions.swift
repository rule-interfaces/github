extension GitHub.API.Installation {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Permissions: Sendable, Equatable, Hashable {
        public let granted: [GitHub.API.Installation.Permission]

        public init(_ granted: [GitHub.API.Installation.Permission] = []) {
            self.granted = granted
        }
    }
}
