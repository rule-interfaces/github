import Product_Macro

extension GitHub.API.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    @Memberwise
    public struct Range: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let base: GitHub.API.Commit.Reference
        public let head: GitHub.API.Commit.Reference
        @Default(GitHub.API.Page.Number.first)
        public let page: GitHub.API.Page.Number
        @Default(GitHub.API.Page.Size.maximum)
        public let size: GitHub.API.Page.Size
    }
}
