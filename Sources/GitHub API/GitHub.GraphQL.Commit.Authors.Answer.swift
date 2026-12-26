extension GitHub.GraphQL.Commit.Authors {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Answer: Equatable, Hashable, Sendable {
        public let commits: [GitHub.GraphQL.Commit.Authorship]

        public init(commits: [GitHub.GraphQL.Commit.Authorship]) {
            self.commits = commits
        }
    }
}
