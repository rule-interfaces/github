extension GitHub.Issue {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Listing: Equatable, Hashable, Sendable {
        public let repository: GitHub.Repository.Slug
        public let state: GitHub.Issue.State
        public let page: GitHub.Page.Number
        public let size: GitHub.Page.Size

        public init(
            repository: GitHub.Repository.Slug,
            state: GitHub.Issue.State = .open,
            page: GitHub.Page.Number = .first,
            size: GitHub.Page.Size = .maximum
        ) {
            self.repository = repository
            self.state = state
            self.page = page
            self.size = size
        }
    }
}

extension GitHub.Issue.Listing: GitHub.Paged {
    public func page(_ number: GitHub.Page.Number, size: GitHub.Page.Size?) -> Self {
        Self(repository: repository, state: state, page: number, size: size ?? self.size)
    }
}
