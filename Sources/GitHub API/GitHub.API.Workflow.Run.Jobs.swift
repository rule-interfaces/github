extension GitHub.API.Workflow.Run {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Jobs: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let run: GitHub.API.Workflow.Run.ID
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            repository: GitHub.API.Repository.Slug,
            run: GitHub.API.Workflow.Run.ID,
            page: GitHub.API.Page.Number = .first,
            size: GitHub.API.Page.Size = .maximum
        ) {
            self.repository = repository
            self.run = run
            self.page = page
            self.size = size
        }
    }
}
