extension GitHub.GraphQL.Owner {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Repositories: Equatable, Hashable, Sendable {
        public let owner: GitHub.API.Owner.Login
        public let `public`: Bool
        public let after: String?
        public let size: GitHub.API.Page.Size

        public init(owner: GitHub.API.Owner.Login, public: Bool = false, after: String? = nil, size: GitHub.API.Page.Size = .maximum) {
            self.owner = owner
            self.public = `public`
            self.after = after
            self.size = size
        }
    }
}

extension GitHub.GraphQL.Owner.Repositories {
    public func next(after page: GitHub.GraphQL.Owner.Repositories.Page) -> Self? {
        page.next.map { Self(owner: owner, public: `public`, after: $0, size: size) }
    }
}
