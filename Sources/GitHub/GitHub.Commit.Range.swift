extension GitHub.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Range: Equatable, Hashable, Sendable {
        public let repository: GitHub.Repository.Slug
        public let base: GitHub.Commit.Reference
        public let head: GitHub.Commit.Reference
        public let page: GitHub.Page.Number
        public let size: GitHub.Page.Size

        public init(
            repository: GitHub.Repository.Slug,
            base: GitHub.Commit.Reference,
            head: GitHub.Commit.Reference,
            page: GitHub.Page.Number = .first,
            size: GitHub.Page.Size = .maximum
        ) {
            self.repository = repository
            self.base = base
            self.head = head
            self.page = page
            self.size = size
        }
    }
}
