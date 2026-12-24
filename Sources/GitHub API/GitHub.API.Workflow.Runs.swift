extension GitHub.API.Workflow {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Runs: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let workflow: GitHub.API.Workflow.Identifier
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(
            repository: GitHub.API.Repository.Slug,
            workflow: GitHub.API.Workflow.Identifier,
            page: GitHub.API.Page.Number = .first,
            size: GitHub.API.Page.Size = .maximum
        ) {
            self.repository = repository
            self.workflow = workflow
            self.page = page
            self.size = size
        }
    }
}
