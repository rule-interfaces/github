extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API request; GitHub takes more fields.
    public struct Draft: Hashable, Sendable {
        public let name: String
        public let description: String
        public let homepage: String?
        public let isPrivate: Bool
        public let hasWiki: Bool
        public let initialized: Bool

        public init(
            name: String,
            description: String,
            homepage: String? = nil,
            isPrivate: Bool,
            hasWiki: Bool,
            initialized: Bool
        ) {
            self.name = name
            self.description = description
            self.homepage = homepage
            self.isPrivate = isPrivate
            self.hasWiki = hasWiki
            self.initialized = initialized
        }
    }
}
