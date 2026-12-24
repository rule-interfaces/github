public import Git
extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Runs: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let branch: Git.Branch
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            repository: GitHub.API.Repository.Slug,
            branch: Git.Branch,
            page: GitHub.API.Page.Number = .first,
            size: GitHub.API.Page.Size = .maximum
        ) {
            self.repository = repository
            self.branch = branch
            self.page = page
            self.size = size
        }
    }
}
