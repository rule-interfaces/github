extension GitHub.Commit {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Author: Equatable, Hashable, Sendable {
        public let name: String?
        public let email: String?
        public let account: GitHub.User.Account?

        public init(name: String?, email: String?, account: GitHub.User.Account?) {
            self.name = name
            self.email = email
            self.account = account
        }
    }
}
