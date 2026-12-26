public import Tagged

extension GitHub.GraphQL {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Account: Equatable, Hashable, Sendable {
        public let id: GitHub.GraphQL.Account.ID
        public let login: GitHub.GraphQL.Account.Login
        public let kind: Kind

        public init(id: GitHub.GraphQL.Account.ID, login: GitHub.GraphQL.Account.Login, kind: Kind) {
            self.id = id
            self.login = login
            self.kind = kind
        }
    }
}

extension GitHub.GraphQL.Account {
    public typealias ID = Tagged<GitHub.GraphQL.Account, UInt64>

    public typealias Login = Tagged<GitHub.GraphQL.Account, String>
}
