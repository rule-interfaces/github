extension GitHub.Commit {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Authorship: Equatable, Hashable, Sendable {
        public let sha: String
        public let authors: [GitHub.Commit.Author]

        public init(sha: String, authors: [GitHub.Commit.Author]) {
            self.sha = sha
            self.authors = authors
        }
    }
}
