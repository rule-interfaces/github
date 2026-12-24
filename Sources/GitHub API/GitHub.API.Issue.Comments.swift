public import IETF_RFC_3339
public import Tagged

extension GitHub.API.Issue {

    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Comments: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let number: GitHub.API.Issue.Number
        public let since: IETF.RFC.`3339`.DateTime?
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            repository: GitHub.API.Repository.Slug,
            number: GitHub.API.Issue.Number,
            since: IETF.RFC.`3339`.DateTime? = nil,
            page: GitHub.API.Page.Number = .first,
            size: GitHub.API.Page.Size = .maximum
        ) {
            self.repository = repository
            self.number = number
            self.since = since
            self.page = page
            self.size = size
        }
    }
}
