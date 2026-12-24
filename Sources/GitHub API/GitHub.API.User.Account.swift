extension GitHub.API.User {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Account: Equatable, Hashable, Sendable {
        public let id: GitHub.API.User.ID
        public let login: GitHub.API.User.Login
        public let kind: Kind

        public init(id: GitHub.API.User.ID, login: GitHub.API.User.Login, kind: Kind) {
            self.id = id
            self.login = login
            self.kind = kind
        }
    }
}
