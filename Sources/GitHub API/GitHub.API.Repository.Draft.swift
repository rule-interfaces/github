import Product_Macro

extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API request; GitHub takes more fields.
    @Memberwise
    public struct Draft: Hashable, Sendable {
        public let name: String
        public let description: String
        @Default(nil)
        public let homepage: String?
        public let isPrivate: Bool
        public let hasWiki: Bool
        public let initialized: Bool
    }
}
