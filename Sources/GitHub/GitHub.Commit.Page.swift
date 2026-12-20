public import IETF_RFC_3339

extension GitHub.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Page: Equatable, Hashable, Sendable {
        public let repository: GitHub.Repository.Slug
        public let since: IETF.RFC.`3339`.DateTime?
        public let page: GitHub.Page.Number
        public let size: GitHub.Page.Size

        public init(
            repository: GitHub.Repository.Slug,
            since: IETF.RFC.`3339`.DateTime? = nil,
            page: GitHub.Page.Number = .first,
            size: GitHub.Page.Size = .maximum
        ) {
            self.repository = repository
            self.since = since
            self.page = page
            self.size = size
        }
    }
}
