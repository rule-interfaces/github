extension GitHub.Installation {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Permissions: Sendable, Equatable, Hashable {
        public let granted: [GitHub.Installation.Permission]

        public init(_ granted: [GitHub.Installation.Permission] = []) {
            self.granted = granted
        }
    }
}
