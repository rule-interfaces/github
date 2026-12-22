extension GitHub.Installation {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Repositories: Equatable, Hashable, Sendable {
        public let page: GitHub.Page.Number
        public let size: GitHub.Page.Size

        public init(page: GitHub.Page.Number = .first, size: GitHub.Page.Size = .maximum) {
            self.page = page
            self.size = size
        }
    }
}
