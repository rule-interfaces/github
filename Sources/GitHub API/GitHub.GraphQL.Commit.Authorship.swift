public import Git
extension GitHub.GraphQL.Commit {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Authorship: Equatable, Hashable, Sendable {
        public let sha: Git.Object.ID
        public let authors: [GitHub.GraphQL.Commit.Author]

        public init(sha: Git.Object.ID, authors: [GitHub.GraphQL.Commit.Author]) {
            self.sha = sha
            self.authors = authors
        }
    }
}
