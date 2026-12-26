public import Tagged

extension GitHub.GraphQL.Commit {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Author: Equatable, Hashable, Sendable {
        public let name: String?
        public let email: Address?
        public let account: GitHub.GraphQL.Account?

        public init(name: String?, email: Address?, account: GitHub.GraphQL.Account?) {
            self.name = name
            self.email = email
            self.account = account
        }
    }
}

extension GitHub.GraphQL.Commit.Author {
    public typealias Address = Tagged<GitHub.GraphQL.Commit.Author, String>
}
