extension GitHub.API.Branch {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Compare: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let base: Name
        public let head: Name

        public init(repository: GitHub.API.Repository.Slug, base: Name, head: Name) {
            self.repository = repository
            self.base = base
            self.head = head
        }
    }
}
