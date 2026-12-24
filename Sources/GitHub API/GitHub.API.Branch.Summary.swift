public import Git
extension GitHub.API.Branch {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Summary: Equatable, Hashable, Sendable {
        public let name: Name
        public let commit: Git.Object.ID
        public let protected: Bool

        public init(name: Name, commit: Git.Object.ID, protected: Bool) {
            self.name = name
            self.commit = commit
            self.protected = protected
        }
    }
}
