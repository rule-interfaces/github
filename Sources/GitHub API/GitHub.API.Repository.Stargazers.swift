extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Stargazers: Equatable, Hashable, Sendable {
        public let owner: GitHub.API.Owner.Login
        public let repository: GitHub.API.Repository.Name
        public let page: GitHub.API.Page.Number?
        public let size: GitHub.API.Page.Size?

        public init(
            owner: GitHub.API.Owner.Login,
            repository: GitHub.API.Repository.Name,
            page: GitHub.API.Page.Number? = nil,
            size: GitHub.API.Page.Size? = nil
        ) {
            self.owner = owner
            self.repository = repository
            self.page = page
            self.size = size
        }
    }
}
