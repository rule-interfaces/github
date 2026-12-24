extension GitHub.API.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Range: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let base: GitHub.API.Commit.Reference
        public let head: GitHub.API.Commit.Reference
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            repository: GitHub.API.Repository.Slug,
            base: GitHub.API.Commit.Reference,
            head: GitHub.API.Commit.Reference,
            page: GitHub.API.Page.Number = .first,
            size: GitHub.API.Page.Size = .maximum
        ) {
            self.repository = repository
            self.base = base
            self.head = head
            self.page = page
            self.size = size
        }
    }
}
