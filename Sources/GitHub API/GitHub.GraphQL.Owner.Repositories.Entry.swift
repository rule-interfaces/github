import Product_Macro

extension GitHub.GraphQL.Owner.Repositories {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Entry: Equatable, Hashable, Sendable {
        public let id: GitHub.API.Repository.ID
        public let name: GitHub.API.Repository.Name
        public let visibility: GitHub.API.Repository.Visibility
        public let archived: Bool
        @Default(false)
        public let empty: Bool
        public let description: String?
    }
}
