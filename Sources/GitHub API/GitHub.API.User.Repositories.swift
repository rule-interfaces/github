public import IETF_RFC_3339
public import Order

extension GitHub.API.User {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Repositories: Equatable, Hashable, Sendable {
        public let visibility: GitHub.API.Repository.Visibility?
        public let affiliation: String?
        public let type: GitHub.API.User.Selection?
        public let sort: GitHub.API.Repository.Sort?
        public let direction: Order.Direction?
        public let page: GitHub.API.Page.Number?
        public let size: GitHub.API.Page.Size?
        public let since: IETF.RFC.`3339`.DateTime?
        public let before: IETF.RFC.`3339`.DateTime?

        public init(
            visibility: GitHub.API.Repository.Visibility? = nil,
            affiliation: String? = nil,
            type: GitHub.API.User.Selection? = nil,
            sort: GitHub.API.Repository.Sort? = nil,
            direction: Order.Direction? = nil,
            page: GitHub.API.Page.Number? = nil,
            size: GitHub.API.Page.Size? = nil,
            since: IETF.RFC.`3339`.DateTime? = nil,
            before: IETF.RFC.`3339`.DateTime? = nil
        ) {
            self.visibility = visibility
            self.affiliation = affiliation
            self.type = type
            self.sort = sort
            self.direction = direction
            self.page = page
            self.size = size
            self.since = since
            self.before = before
        }
    }
}
