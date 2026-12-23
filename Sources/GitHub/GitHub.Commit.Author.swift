public import Tagged

extension GitHub.Commit {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Author: Equatable, Hashable, Sendable {
        public let name: String?
        public let email: Address?
        public let account: GitHub.User.Account?

        public init(name: String?, email: Address?, account: GitHub.User.Account?) {
            self.name = name
            self.email = email
            self.account = account
        }
    }
}

extension GitHub.Commit.Author {
    public typealias Address = Tagged<GitHub.Commit.Author, String>
}
