extension GitHub.API.Owner.Repositories {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Entry: Equatable, Hashable, Sendable {
        public let id: GitHub.API.Repository.ID
        public let name: GitHub.API.Repository.Name
        public let visibility: GitHub.API.Repository.Visibility
        public let archived: Bool
        public let empty: Bool
        public let description: String?

        public init(
            id: GitHub.API.Repository.ID,
            name: GitHub.API.Repository.Name,
            visibility: GitHub.API.Repository.Visibility,
            archived: Bool,
            empty: Bool = false,
            description: String?
        ) {
            self.id = id
            self.name = name
            self.visibility = visibility
            self.archived = archived
            self.empty = empty
            self.description = description
        }
    }
}
