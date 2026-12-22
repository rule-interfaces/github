extension GitHub.Commit {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    public struct Authors: Equatable, Hashable, Sendable {
        public let nodes: [String]

        public init?(nodes: [String]) {
            guard (1...GitHub.Page.Size.maximum.count).contains(nodes.count) else { return nil }
            self.nodes = nodes
        }
    }
}

extension GitHub.Commit.Authors {
    public init?(_ commits: [GitHub.Commit]) {
        self.init(nodes: commits.map(\.node))
    }
}
