extension GitHub.Commit.Authors {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Answer: Equatable, Hashable, Sendable {
        public let commits: [GitHub.Commit.Authorship]

        public init(commits: [GitHub.Commit.Authorship]) {
            self.commits = commits
        }
    }
}
