extension GitHub.API.Commit.Authors {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    public struct Answer: Equatable, Hashable, Sendable {
        public let commits: [GitHub.API.Commit.Authorship]

        public init(commits: [GitHub.API.Commit.Authorship]) {
            self.commits = commits
        }
    }
}
