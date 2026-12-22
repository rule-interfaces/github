extension GitHub.User {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Account: Equatable, Hashable, Sendable {
        public let id: GitHub.User.ID
        public let login: GitHub.User.Login
        public let kind: Kind

        public init(id: GitHub.User.ID, login: GitHub.User.Login, kind: Kind) {
            self.id = id
            self.login = login
            self.kind = kind
        }
    }
}
