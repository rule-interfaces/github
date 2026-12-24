extension GitHub.API.Organization {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Repositories: Equatable, Hashable, Sendable {
        public let organization: GitHub.API.Organization.Name
        public let type: GitHub.API.Organization.Selection
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            organization: GitHub.API.Organization.Name,
            type: GitHub.API.Organization.Selection,
            page: GitHub.API.Page.Number,
            size: GitHub.API.Page.Size
        ) {
            self.organization = organization
            self.type = type
            self.page = page
            self.size = size
        }
    }
}
