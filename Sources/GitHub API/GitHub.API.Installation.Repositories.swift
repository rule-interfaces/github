extension GitHub.API.Installation {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Repositories: Equatable, Hashable, Sendable {
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(page: GitHub.API.Page.Number = .first, size: GitHub.API.Page.Size = .maximum) {
            self.page = page
            self.size = size
        }
    }
}
