extension GitHub.API.Issue {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Listing: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let state: GitHub.API.Issue.State
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            repository: GitHub.API.Repository.Slug,
            state: GitHub.API.Issue.State = .open,
            page: GitHub.API.Page.Number = .first,
            size: GitHub.API.Page.Size = .maximum
        ) {
            self.repository = repository
            self.state = state
            self.page = page
            self.size = size
        }
    }
}

extension GitHub.API.Issue.Listing: GitHub.API.Paged {
    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, state: state, page: number, size: size ?? self.size)
    }
}
