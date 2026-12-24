extension GitHub.API.Workflow {
    @frozen public struct Page: Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let page: GitHub.API.Page.Number
        public let size: GitHub.API.Page.Size

        public init(repository: GitHub.API.Repository.Slug, page: GitHub.API.Page.Number = .first, size: GitHub.API.Page.Size = .maximum) {
            self.repository = repository
            self.page = page
            self.size = size
        }
    }
}
